import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:forgot_pay/services/dbase.dart';
import 'package:forgot_pay/services/pay_task_service.dart';
import 'package:forgot_pay/services/notification_service.dart';

class CreateNote extends StatefulWidget {
  final PayTaskService taskService;
  final PayTask? task;

  const CreateNote({super.key, required this.taskService, this.task});

  @override
  State<CreateNote> createState() => _CreateNoteState();
}

class _CreateNoteState extends State<CreateNote> {
  PayTaskService get _service => widget.taskService;

  bool get _isEditing => widget.task != null;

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
  void initState() {
    super.initState();

    final task = widget.task;
    if (task == null) return;

    _title.text = task.name;
    _description.text = task.description ?? '';
    _note.text = task.note ?? '';
    _price.text = task.price.toString();
    _isReplay = task.isReplay;
    _notification = task.notification;
  }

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

    final savedDate = _notification ?? today;
    final initialDate = DateTime(
      savedDate.year,
      savedDate.month,
      savedDate.day,
    );

    final firstDate = initialDate.isBefore(today) ? initialDate : today;

    final defaultLastDate = DateTime(today.year + 10, 12, 31);
    final lastDate = initialDate.isAfter(defaultLastDate)
        ? initialDate
        : defaultLastDate;

    final date = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: firstDate,
      lastDate: lastDate,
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
      final name = _title.text.trim();
      final price = int.parse(_price.text.trim());
      final date = _notification!;
      final task = widget.task;

      final int id;

      if (task == null) {
        id = await _service.add(
          name: name,
          description: description.isEmpty ? null : description,
          note: note.isEmpty ? null : note,
          price: price,
          notification: date,
          isReplay: _isReplay,
        );
      } else {
        id = task.id;

        await _service.update(
          id: id,
          name: name,
          description: description.isEmpty ? null : description,
          note: note.isEmpty ? null : note,
          price: price,
          notification: date,
          isReplay: _isReplay,
        );
      }

      // Запись уже сохранена. Ошибку уведомлений обрабатываем отдельно,
      // чтобы повторное сохранение не создало дубликат.
      String? notificationWarning;

      try {
        final notifications = NotificationService.instance;
        final allowed = await notifications.requestPermission();

        if (allowed) {
          await notifications.scheduleForTask(
            taskId: id,
            title: name,
            price: price,
            date: date,
            isReplay: _isReplay,
          );
        } else {
          // Убираем прежнее расписание при редактировании.
          await notifications.cancelForTask(id);

          notificationWarning =
              'Запись сохранена. Для напоминаний разрешите '
              'уведомления в настройках приложения.';
        }
      } catch (error) {
        debugPrint('Ошибка планирования уведомлений: $error');

        notificationWarning =
            'Запись сохранена, но уведомления настроить не удалось.';
      }

      if (!mounted) return;

      if (notificationWarning != null) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(notificationWarning)));
      }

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
    return PopScope(
      canPop: !_saving,
      child: Padding(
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
                _isEditing ? 'Редактировать заметку' : 'Создать заметку',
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
                  ),
                  child: Text(
                    _notification == null
                        ? 'Выберите дату'
                        : _formatDate(_notification!),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                controlAffinity: ListTileControlAffinity.leading,
                title: const Text('Включить повтор'),
                value: _isReplay,
                onChanged: _saving
                    ? null
                    : (value) {
                        setState(() {
                          _isReplay = value ?? true;
                        });
                      },
              ),
              const SizedBox(height: 16),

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
      ),
    );
  }
}
