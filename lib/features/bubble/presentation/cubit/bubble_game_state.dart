import 'package:flutter/material.dart';

class BubbleData {
  final int id;
  final Color color;
  final double left;
  final double top;
  final bool visible;

  const BubbleData({
    required this.id,
    required this.color,
    required this.left,
    required this.top,
    required this.visible,
  });

  BubbleData copyWith({
    int? id,
    Color? color,
    double? left,
    double? top,
    bool? visible,
  }) {
    return BubbleData(
      id: id ?? this.id,
      color: color ?? this.color,
      left: left ?? this.left,
      top: top ?? this.top,
      visible: visible ?? this.visible,
    );
  }
}

class BubbleGameState {
  final Color targetColor;
  final String targetColorName;
  final int score;
  final bool showReward;
  final List<BubbleData> bubbles;
  final String? snackMessage;

  const BubbleGameState({
    required this.targetColor,
    required this.targetColorName,
    required this.score,
    required this.showReward,
    required this.bubbles,
    this.snackMessage,
  });

  factory BubbleGameState.initial() {
    return const BubbleGameState(
      targetColor: Colors.red,
      targetColorName: 'Red',
      score: 0,
      showReward: false,
      bubbles: [],
      snackMessage: null,
    );
  }

  BubbleGameState copyWith({
    Color? targetColor,
    String? targetColorName,
    int? score,
    bool? showReward,
    List<BubbleData>? bubbles,
    String? snackMessage,
    bool clearSnackMessage = false,
  }) {
    return BubbleGameState(
      targetColor: targetColor ?? this.targetColor,
      targetColorName: targetColorName ?? this.targetColorName,
      score: score ?? this.score,
      showReward: showReward ?? this.showReward,
      bubbles: bubbles ?? this.bubbles,
      snackMessage: clearSnackMessage
          ? null
          : snackMessage ?? this.snackMessage,
    );
  }
}
