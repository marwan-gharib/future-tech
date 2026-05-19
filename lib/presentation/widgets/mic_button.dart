import 'package:flutter/material.dart';

class MicButton extends StatelessWidget {
  final void Function(LongPressStartDetails) onLongPressStart;
  final void Function(LongPressEndDetails) onLongPressEnd;
  final void Function() onTap;
  final bool isListening;

  const MicButton({
    super.key,
    required this.onLongPressStart,
    required this.onLongPressEnd,
    required this.onTap,
    required this.isListening,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onLongPressStart: onLongPressStart,
      onLongPressEnd: onLongPressEnd,
      onTap: onTap,
      child: AnimatedScale(
        scale: isListening ? 1.2 : 1.0,
        duration: const Duration(milliseconds: 200),
        child: Container(
          height: 70,
          width: 70,
          decoration: BoxDecoration(
              color: const Color.fromARGB(221, 106, 139, 53),
              borderRadius: BorderRadius.circular(50)),
          child: const Icon(Icons.mic, color: Colors.white, size: 30),
        ),
      ),
    );
  }
}
