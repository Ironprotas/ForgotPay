import 'package:flutter/material.dart';

class Createnotedialodwiget extends StatefulWidget {
  const Createnotedialodwiget({super.key});

  @override
  State<Createnotedialodwiget> createState() => _CreatenotedialodwigetState();
}

class _CreatenotedialodwigetState extends State<Createnotedialodwiget> {
  final _controller = TextEditingController();
  String? _error;

  void _save() {
    final text = _controller.text.trim();
    if (text.isEmpty) {
      setState(() {
        _error = "Текст";
      });
      return;
    }
    Navigator.of(context).pop(text);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Создать заметку'),
      content: TextField(
        controller: _controller,
        autofocus: true,
        minLines: 3,
        maxLines: 6,
        decoration: InputDecoration(
          hintText: 'Текст заметки',
          border: const OutlineInputBorder(),
          errorText: _error,
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Отмена'),
        ),
        FilledButton(onPressed: _save, child: const Text('Создать')),
      ],
    );
  }
}
