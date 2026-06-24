import 'dart:io';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'cubit/camera_challenge_cubit.dart';
import 'cubit/camera_challenge_state.dart';

class CameraChallengeScreen extends StatelessWidget {
  const CameraChallengeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CameraChallengeCubit()..initializeCamera(),
      child: const CameraChallengeView(),
    );
  }
}

class CameraChallengeView extends StatelessWidget {
  const CameraChallengeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8E7),
      body: SafeArea(
        child: BlocBuilder<CameraChallengeCubit, CameraChallengeState>(
          builder: (context, state) {
            final cubit = context.read<CameraChallengeCubit>();

            return Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFD66B),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          '${state.foundCount}/${state.targetCount} Found',
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF5A3E2B),
                          ),
                        ),
                      ),
                      if (state.showReward)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.green.shade100,
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: const Text(
                            'Star earned!',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                              color: Colors.green,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Find ${state.targetCount} ${state.targetLabel}s',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF5A3E2B),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    state.feedback,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF7A5C45),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(24),
                      child: state.isInitializing
                          ? const Center(child: CircularProgressIndicator())
                          : state.isCameraReady &&
                                cubit.cameraController != null &&
                                cubit.cameraController!.value.isInitialized
                          ? CameraPreview(cubit.cameraController!)
                          : const Center(child: Text('Camera not ready')),
                    ),
                  ),
                  const SizedBox(height: 16),
                  if (state.imagePath != null)
                    Container(
                      height: 100,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: Colors.white,
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Image.file(
                        File(state.imagePath!),
                        fit: BoxFit.cover,
                      ),
                    ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: state.isProcessing
                              ? null
                              : () => cubit.captureAndCheck(),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFFFB84D),
                            padding: const EdgeInsets.symmetric(vertical: 18),
                          ),
                          child: Text(
                            state.isProcessing ? 'Checking...' : 'Snap Object',
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  TextButton(
                    onPressed: () => cubit.resetChallenge(),
                    child: const Text(
                      'Reset Challenge',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
