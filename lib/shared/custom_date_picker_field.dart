import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:koru_finance/app/theme/app_colors.dart';
import 'package:koru_finance/shared/custom_text_form_field.dart';

class CustomDatePickerField extends StatefulWidget {
  final String? hintText;
  final DateTime? value;
  final ValueChanged<DateTime>? onChanged;
  final bool obrigatorio;

  const CustomDatePickerField({
    super.key,
    this.hintText = 'Selecione uma data',
    this.obrigatorio = false,
    this.value,
    this.onChanged,
  });

  @override
  State<CustomDatePickerField> createState() => _CustomDatePickerFieldState();
}

class _CustomDatePickerFieldState extends State<CustomDatePickerField> {
  static final _formato = DateFormat('yyyy-MM-dd');

  late final TextEditingController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = TextEditingController(text: _formatar(widget.value));
  }

  // Mantém o texto sincronizado quando o valor muda por fora (ex.: modo edição)
  @override
  void didUpdateWidget(covariant CustomDatePickerField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.value != widget.value) {
      _ctrl.text = _formatar(widget.value);
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  String _formatar(DateTime? d) => d == null ? '' : _formato.format(d);

  Future<DateTime?> _pickDate(BuildContext context) {
    final now = DateTime.now();
    final inicial = widget.value ?? now;

    return showDatePicker(
      context: context,
      locale: const Locale('pt', 'BR'),
      initialDate: inicial,
      firstDate: DateTime(1900),
      lastDate: now.add(const Duration(days: 1900)),
      helpText: 'Selecione uma data',
      cancelText: 'Cancelar',
      confirmText: 'Confirmar',
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: Theme.of(context).colorScheme.copyWith(
              primary: AppColors.primary,
              onPrimary: Colors.white,
              onSurface: Colors.black87,
            ),
          ),
          child: child!,
        );
      },
    );
  }

  Future<void> _abrirPicker(BuildContext context) async {
    FocusScope.of(context).unfocus();

    final data = await _pickDate(context);
    if (data == null || !mounted) return;

    _ctrl.text = _formatar(data);
    widget.onChanged?.call(data);
  }

  @override
  Widget build(BuildContext context) {
    final w = widget;
    return CustomTextFormField(
      readOnly: true,
      prefixIcon: Icons.date_range,
      controller: _ctrl,
      obrigatorio: w.obrigatorio,
      hintText: w.hintText,
      onTap: () => _abrirPicker(context),
    );
  }
}
