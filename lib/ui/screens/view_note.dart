import 'package:flutter/material.dart';
import 'package:forgot_pay/services/dbase.dart';
import 'package:forgot_pay/ui/colors.dart';

class ViewNote extends StatelessWidget {
  final PayTask task;

  const ViewNote({super.key, required this.task});

  Widget _buildSection(String title, String? value) {
    final text = value?.trim();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: AppColors.primary,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 6),
        SelectableText(
          text == null || text.isEmpty ? 'Не указано' : text,
          style: const TextStyle(color: AppColors.textPrimary),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppColors.surface,
      title: SelectableText(
        task.name,
        style: Theme.of(context).textTheme.titleLarge?.copyWith(
          color: AppColors.textPrimary,
          fontWeight: FontWeight.bold,
        ),
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSection('Описание', task.description),
            const SizedBox(height: 20),
            _buildSection('Примечание', task.note),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Закрыть'),
        ),
      ],
    );
  }
}
