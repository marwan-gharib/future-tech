import 'package:flutter/material.dart';

class MicButton extends StatelessWidget {
  final void Function(TapDownDetails) onTapDown;
  final void Function(TapUpDetails) onTapUp;

  const MicButton({
    super.key,
    required this.onTapDown,
    required this.onTapUp,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: onTapDown,
      onTapUp: onTapUp,
      child: Container(
        height: 70,
        width: 70,
        decoration: BoxDecoration(
            color: const Color.fromARGB(221, 106, 139, 53),
            borderRadius: BorderRadius.circular(50)),
        child: const Icon(Icons.mic, color: Colors.white, size: 30),
      ),
    );
  }
}
