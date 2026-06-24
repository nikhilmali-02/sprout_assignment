import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'cubit/bubble_game_cubit.dart';
import 'cubit/bubble_game_state.dart';

class BubbleGameScreen extends StatelessWidget {
  const BubbleGameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => BubbleGameCubit(),
      child: const BubbleGameView(),
    );
  }
}

class BubbleGameView extends StatelessWidget {
  const BubbleGameView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<BubbleGameCubit, BubbleGameState>(
      listenWhen: (previous, current) =>
          previous.snackMessage != current.snackMessage &&
          current.snackMessage != null,
      listener: (context, state) {
        final message = state.snackMessage;
        if (message == null) return;

        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(message),
            duration: const Duration(milliseconds: 700),
          ),
        );
        context.read<BubbleGameCubit>().clearSnackMessage();
      },
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: BlocBuilder<BubbleGameCubit, BubbleGameState>(
              builder: (context, state) {
                return Column(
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
                          child: Row(
                            children: [
                              const Icon(
                                Icons.star_rounded,
                                color: Colors.orange,
                                size: 28,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                '${state.score} Stars',
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w800,
                                  color: Color(0xFF5A3E2B),
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (state.showReward)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.pink.shade100,
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: const Text(
                              'Yay! Sticker Won!',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                                color: Color(0xFF7A2E52),
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'Tap the ${state.targetColorName} Bubble!',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.w900,
                        color: Color(0xFF5A3E2B),
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Pop the right bubble to win stars',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF7A5C45),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Expanded(
                      child: Stack(
                        children: state.bubbles.map((bubble) {
                          return _FloatingBubble(
                            key: ValueKey(bubble.id),
                            bubble: bubble,
                            onTap: () => context
                                .read<BubbleGameCubit>()
                                .onBubbleTap(bubble),
                          );
                        }).toList(),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _FloatingBubble extends StatefulWidget {
  final BubbleData bubble;
  final VoidCallback onTap;

  const _FloatingBubble({super.key, required this.bubble, required this.onTap});

  @override
  State<_FloatingBubble> createState() => _FloatingBubbleState();
}

class _FloatingBubbleState extends State<_FloatingBubble>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final double _phase;
  late final double _amplitude;

  @override
  void initState() {
    super.initState();
    _phase = widget.bubble.id * 0.9;
    _amplitude = 6 + (widget.bubble.id % 3) * 2;

    _controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 1400 + (widget.bubble.id * 180)),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bubble = widget.bubble;

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final dy =
            math.sin((_controller.value * 2 * math.pi) + _phase) * _amplitude;

        return Positioned(
          left: bubble.left,
          top: bubble.top + dy,
          child: GestureDetector(
            onTap: widget.onTap,
            child: AnimatedScale(
              scale: bubble.visible ? 1 : 0,
              duration: const Duration(milliseconds: 250),
              child: AnimatedOpacity(
                opacity: bubble.visible ? 1 : 0,
                duration: const Duration(milliseconds: 250),
                child: child,
              ),
            ),
          ),
        );
      },
      child: Container(
        width: 95,
        height: 95,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: bubble.color.withValues(alpha: 0.85),
          boxShadow: [
            BoxShadow(
              color: bubble.color.withValues(alpha: 0.35),
              blurRadius: 20,
              spreadRadius: 4,
            ),
          ],
        ),
        child: Align(
          alignment: Alignment.topLeft,
          child: Container(
            margin: const EdgeInsets.all(14),
            width: 18,
            height: 18,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.7),
              shape: BoxShape.circle,
            ),
          ),
        ),
      ),
    );
  }
}
