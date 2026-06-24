import 'package:camera/camera.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_mlkit_image_labeling/google_mlkit_image_labeling.dart';
import 'camera_challenge_state.dart';

class CameraChallengeCubit extends Cubit<CameraChallengeState> {
  CameraChallengeCubit() : super(CameraChallengeState.initial());

  CameraController? cameraController;
  final ImageLabeler _imageLabeler = ImageLabeler(
    options: ImageLabelerOptions(confidenceThreshold: 0.6),
  );

  Future<void> initializeCamera() async {
    emit(state.copyWith(isInitializing: true, feedback: 'Opening camera...'));

    final cameras = await availableCameras();
    final backCamera = cameras.firstWhere(
      (camera) => camera.lensDirection == CameraLensDirection.back,
      orElse: () => cameras.first,
    );

    cameraController = CameraController(
      backCamera,
      ResolutionPreset.medium,
      enableAudio: false,
    );

    await cameraController!.initialize();

    emit(
      state.copyWith(
        isInitializing: false,
        isCameraReady: true,
        feedback: 'Find ${state.targetCount} ${state.targetLabel}s',
      ),
    );
  }

  Future<void> captureAndCheck() async {
    if (cameraController == null ||
        !cameraController!.value.isInitialized ||
        state.isProcessing) {
      return;
    }

    emit(state.copyWith(isProcessing: true, feedback: 'Checking image...'));

    final file = await cameraController!.takePicture();
    final inputImage = InputImage.fromFilePath(file.path);
    final labels = await _imageLabeler.processImage(inputImage);

    final matched = labels.any((label) {
      final name = label.label.toLowerCase().trim();
      return state.acceptedLabels.any(
        (accepted) => name.contains(accepted) || accepted.contains(name),
      );
    });

    if (matched) {
      final nextCount = state.foundCount + 1;
      final completed = nextCount >= state.targetCount;

      emit(
        state.copyWith(
          isProcessing: false,
          foundCount: nextCount,
          imagePath: file.path,
          showReward: true,
          feedback: completed
              ? 'Amazing! You found all ${state.targetCount} ${state.targetLabel}s!'
              : 'Great job! You found $nextCount of ${state.targetCount}',
        ),
      );
    } else {
      emit(
        state.copyWith(
          isProcessing: false,
          imagePath: file.path,
          showReward: false,
          feedback: 'Not a ${state.targetLabel}. Try again!',
        ),
      );
    }
  }

  Future<void> resetChallenge() async {
    emit(
      state.copyWith(
        foundCount: 0,
        showReward: false,
        imagePath: null,
        feedback: 'Find ${state.targetCount} ${state.targetLabel}s',
      ),
    );
  }

  @override
  Future<void> close() async {
    await cameraController?.dispose();
    await _imageLabeler.close();
    return super.close();
  }
}
