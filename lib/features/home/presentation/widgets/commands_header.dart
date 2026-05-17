import 'package:flutter/material.dart';
import 'package:toggle_switch/toggle_switch.dart';

class CommandsHeader extends StatelessWidget {
  final int? isArabic;
  final ValueNotifier<bool> isListeningNotifier;
  final void Function(int?) onToggle;

  const CommandsHeader({
    super.key,
    required this.isArabic,
    required this.isListeningNotifier,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(10, 50, 10, 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            "Future Tech",
            style: TextStyle(
                fontSize: 25, fontWeight: FontWeight.w900, color: Colors.white),
          ),
          ValueListenableBuilder<bool>(
            valueListenable: isListeningNotifier,
            builder: (context, isListening, _) {
              return Icon(
                  isListening
                      ? Icons.mic_none_outlined
                      : Icons.mic_off_outlined,
                  color: isListening
                      ? const Color.fromARGB(221, 106, 139, 53)
                      : Colors.white,
                  size: 25);
            },
          ),
          ToggleSwitch(
            minWidth: 50.0,
            minHeight: 40.0,
            initialLabelIndex: isArabic,
            cornerRadius: 20.0,
            activeFgColor: Colors.white,
            inactiveBgColor: Colors.grey,
            inactiveFgColor: Colors.white,
            totalSwitches: 2,
            labels: const ["EN", "AR"],
            iconSize: 30.0,
            activeBgColors: const [
              [
                Color.fromARGB(221, 106, 139, 53),
                Color.fromARGB(221, 106, 139, 53)
              ],
              [
                Color.fromARGB(221, 106, 139, 53),
                Color.fromARGB(221, 106, 139, 53)
              ]
            ],
            curve: Curves.bounceInOut,
            onToggle: onToggle,
          ),
        ],
      ),
    );
  }
}
