import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../presentation/cubits/command_cubit.dart';

class CommandInputField extends StatelessWidget {
  final Key keyField;
  final TextEditingController controller;
  final bool isArabic;
  final void Function(String) onSend;

  const CommandInputField({
    super.key,
    required this.keyField,
    required this.controller,
    required this.isArabic,
    required this.onSend,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: TextFormField(
        key: keyField,
        cursorColor: Colors.black,
        textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
        validator: (value) {
          if (value!.isEmpty || context.read<CommandCubit>().isValidCommand(value, isArabic ? 'ar_SA' : 'en_US')) {
            return null;
          }
          return "Wrong Command";
        },
        onChanged: (_) => Form.of(context).validate(),
        controller: controller,
        decoration: InputDecoration(
          fillColor: const Color.fromARGB(69, 0, 0, 0),
          filled: true,
          border: const OutlineInputBorder(),
          focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30),
              borderSide: const BorderSide(color: Colors.white, width: 3)),
          enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30),
              borderSide: const BorderSide(
                  color: Color.fromARGB(221, 106, 139, 53), width: 3)),
          suffix: IconButton(
              onPressed: () => onSend(controller.text),
              icon: const Icon(Icons.send, color: Colors.white, size: 30)),
        ),
        style: const TextStyle(fontSize: 20, color: Colors.white),
      ),
    );
  }
}
