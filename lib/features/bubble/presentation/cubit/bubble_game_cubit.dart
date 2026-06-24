import 'dart:math';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bubble_game_state.dart';

class BubbleGameCubit extends Cubit<BubbleGameState> {
  BubbleGameCubit() : super(BubbleGameState.initial()) {
    startGame();
  }

  final AudioPlayer _audioPlayer = AudioPlayer();
  final Random _random = Random();

  Future<void> _playPopSound() async {
    await _audioPlayer.stop();
    await _audioPlayer.play(AssetSource('../assests/audio/pop.mp3'));
  }

  final List<Color> _colorOptions = [
    Colors.red,
    Colors.blue,
    Colors.green,
    Colors.purple,
    Colors.orange,
  ];

  void startGame() {
    final target = _pickRandomColor();
    emit(
      state.copyWith(
        targetColor: target,
        targetColorName: _colorName(target),
        score: 0,
        showReward: false,
        bubbles: _generateBubbles(),
        clearSnackMessage: true,
      ),
    );
  }

  void onBubbleTap(BubbleData bubble) {
    if (!bubble.visible) return;

    if (bubble.color == state.targetColor) {
      _playPopSound();
      final updatedBubbles = state.bubbles.map((item) {
        if (item.id == bubble.id) {
          return item.copyWith(visible: false);
        }
        return item;
      }).toList();

      final nextScore = state.score + 1;
      final reward = nextScore % 5 == 0;

      emit(
        state.copyWith(
          score: nextScore,
          showReward: reward,
          bubbles: updatedBubbles,
          clearSnackMessage: true,
        ),
      );

      Future.delayed(const Duration(milliseconds: 350), () {
        final nextTarget = _pickRandomColor();
        emit(
          state.copyWith(
            targetColor: nextTarget,
            targetColorName: _colorName(nextTarget),
            bubbles: _generateBubbles(),
            clearSnackMessage: true,
          ),
        );
      });
    } else {
      emit(state.copyWith(snackMessage: 'Oops! Try the target color.'));
    }
  }

  void clearSnackMessage() {
    emit(state.copyWith(clearSnackMessage: true));
  }

  List<BubbleData> _generateBubbles() {
    return List.generate(5, (index) {
      return BubbleData(
        id: index,
        color: _colorOptions[index],
        left: 20.0 + (index * 55),
        top: 80.0 + ((index % 3) * 140),
        visible: true,
      );
    });
  }

  Color _pickRandomColor() {
    return _colorOptions[_random.nextInt(_colorOptions.length)];
  }

  String _colorName(Color color) {
    if (color == Colors.red) return 'Red';
    if (color == Colors.blue) return 'Blue';
    if (color == Colors.green) return 'Green';
    if (color == Colors.purple) return 'Purple';
    if (color == Colors.orange) return 'Orange';
    return 'Red';
  }

  @override
  Future<void> close() async {
    await _audioPlayer.dispose();
    return super.close();
  }
}
