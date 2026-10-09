import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:forgot_pay/services/pay_task_service.dart';

class CreateNote extends StatefulWidget {
  final PayTaskService taskService;
  const CreateNote({super.key, required this.taskService});

  @override
  State<CreateNote> createState() => _CreateNoteState();
}

class _CreateNoteState extends State<CreateNote> {
  PayTaskService get _service => widget.taskService;

  final _title = TextEditingController();
  final _description = TextEditingController();
  final _note = TextEditingController();
  final _price = TextEditingController();
  bool _isReplay = true;
  DateTime? _notification;

  String? _titleError;
  String? _priceError;
  String? _dateError;

  bool _saving = false;

  @override
  void dispose() {
    _title.dispose();
    _description.dispose();
    _note.dispose();
    _price.dispose();
    super.dispose();
  }

  bool _validate() {
    final price = int.tryParse(_price.text.trim());

    setState(() {
      _titleError = _title.text.trim().isEmpty ? 'Введите заголовок' : null;

      _priceError = price == null || price <= 0
          ? 'Введите целую сумму больше нуля'
          : null;

      _dateError = _notification == null ? 'Выберите дату напоминания' : null;
    });

    return _titleError == null && _priceError == null && _dateError == null;
  }

  Future<void> _selectDate() async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    final date = await showDatePicker(
      context: context,
      initialDate: _notification ?? today,
      firstDate: today,
      lastDate: DateTime(today.year + 10, 12, 31),
    );

    if (!mounted || date == null) return;

    setState(() {
      _notification = date;
      _dateError = null;
    });
  }

  String _formatDate(DateTime date) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');

    return '$day.$month.${date.year}';
  }

  Future<void> _save() async {
    if (_saving || !_validate()) return;

    setState(() => _saving = true);

    try {
      final description = _description.text.trim();
      final note = _note.text.trim();

      await _service.add(
        name: _title.text.trim(),
        description: description.isEmpty ? null : description,
        note: note.isEmpty ? null : note,
        price: int.parse(_price.text.trim()),
        notification: _notification!,
        isReplay: _isReplay ?? true,
      );

      if (!mounted) return;

      Navigator.pop(context, true);
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Не удалось сохранить запись. Попробуйте ещё раз.'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _saving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        20,
        20,
        MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Создать заметку',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 20),

            TextField(
              controller: _title,
              enabled: !_saving,
              textCapitalization: TextCapitalization.sentences,
              textInputAction: TextInputAction.next,
              decoration: InputDecoration(
                labelText: 'Заголовок',
                hintText: 'Например, оплата интернета',
                errorText: _titleError,
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),

            TextField(
              controller: _description,
              enabled: !_saving,
              minLines: 2,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: 'Описание',
                hintText: 'Необязательно',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),

            TextField(
              controller: _note,
              enabled: !_saving,
              minLines: 2,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: 'Примечание',
                hintText: 'Необязательно',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),

            TextField(
              controller: _price,
              enabled: !_saving,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              decoration: InputDecoration(
                labelText: 'Сумма',
                hintText: 'Например, 750',
                suffixText: '₽',
                errorText: _priceError,
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),

            InkWell(
              onTap: _saving ? null : _selectDate,
              borderRadius: BorderRadius.circular(4),
              child: InputDecorator(
                decoration: InputDecoration(
                  labelText: 'Дата напоминания',
                  enabled: !_saving,
                  errorText: _dateError,
                  suffixIcon: const Icon(Icons.calendar_month),
                  border: const OutlineInputBorder(),
                ),
                child: Text(
                  _notification == null
                      ? 'Выберите дату'
                      : _formatDate(_notification!),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Checkbox(
                  value: _isReplay,
                  onChanged: (bool? newValue) {
                    setState(() {
                      _isReplay = newValue ?? true;
                    });
                  },
                ),
                const Text("Включит повтор"),
              ],
            ),
            FilledButton(
              onPressed: _saving ? null : _save,
              child: _saving
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('Сохранить'),
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: _saving ? null : () => Navigator.pop(context),
              child: const Text('Отмена'),
            ),
          ],
        ),
      ),
    );
  }
}
