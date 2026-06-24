class CameraChallengeState {
  final bool isInitializing;
  final bool isCameraReady;
  final bool isProcessing;
  final int foundCount;
  final int targetCount;
  final String targetLabel;
  final List<String> acceptedLabels;
  final String feedback;
  final String? imagePath;
  final bool showReward;

  const CameraChallengeState({
    required this.isInitializing,
    required this.isCameraReady,
    required this.isProcessing,
    required this.foundCount,
    required this.targetCount,
    required this.targetLabel,
    required this.acceptedLabels,
    required this.feedback,
    required this.imagePath,
    required this.showReward,
  });

  factory CameraChallengeState.initial() {
    return const CameraChallengeState(
      isInitializing: true,
      isCameraReady: false,
      isProcessing: false,
      foundCount: 0,
      targetCount: 3,
      targetLabel: 'flower',
      acceptedLabels: ['flower', 'plant', 'petal', 'flora'],
      feedback: 'Find 3 flowers',
      imagePath: null,
      showReward: false,
    );
  }

  CameraChallengeState copyWith({
    bool? isInitializing,
    bool? isCameraReady,
    bool? isProcessing,
    int? foundCount,
    int? targetCount,
    String? targetLabel,
    List<String>? acceptedLabels,
    String? feedback,
    String? imagePath,
    bool? showReward,
  }) {
    return CameraChallengeState(
      isInitializing: isInitializing ?? this.isInitializing,
      isCameraReady: isCameraReady ?? this.isCameraReady,
      isProcessing: isProcessing ?? this.isProcessing,
      foundCount: foundCount ?? this.foundCount,
      targetCount: targetCount ?? this.targetCount,
      targetLabel: targetLabel ?? this.targetLabel,
      acceptedLabels: acceptedLabels ?? this.acceptedLabels,
      feedback: feedback ?? this.feedback,
      imagePath: imagePath ?? this.imagePath,
      showReward: showReward ?? this.showReward,
    );
  }
}
