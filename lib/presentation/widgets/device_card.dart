import 'package:flutter/material.dart';

class DeviceCard extends StatelessWidget {
  final Widget leading;
  final String title;
  final bool status;
  final ValueChanged<bool> onToggle;

  const DeviceCard({
    super.key,
    required this.leading,
    required this.title,
    required this.status,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.fromLTRB(3, 2, 3, 2),
      color: const Color.fromARGB(80, 0, 0, 0),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(10, 15, 10, 15),
        child: ListTile(
          leading: leading,
          title: Text(
            title,
            style: const TextStyle(color: Colors.white),
          ),
          trailing: Switch(
            activeTrackColor: const Color.fromARGB(221, 106, 139, 53),
            inactiveThumbColor: Colors.black,
            inactiveTrackColor: Colors.white,
            value: status,
            onChanged: onToggle,
          ),
        ),
      ),
    );
  }
}
