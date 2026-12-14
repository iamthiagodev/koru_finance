import 'package:flutter/material.dart';
import 'package:koru_finance/app/theme/app_colors.dart';

class CustomDropdownButton<T> extends StatefulWidget {
  final List<DropdownMenuItem> itens;
  final dynamic valueInitial;
  final ValueChanged onChanged;
  final bool obrigatorio;

  const CustomDropdownButton({
    super.key,
    this.obrigatorio = false,
    required this.itens,
    required this.onChanged,
    this.valueInitial,
  });

  @override
  State<CustomDropdownButton<T>> createState() =>
      _CustomDropdownButtonState<T>();
}

class _CustomDropdownButtonState<T> extends State<CustomDropdownButton<T>> {
  final GlobalKey<FormFieldState<String>> _fieldKey = GlobalKey();

  static String? _defaultValidator(Object? v) {
    if (v == null) return 'Campo Obrigatório';
    if (v is String && v.trim().isEmpty) return 'Campo Obrigatório';
    return null;
  }

  @override
  void didUpdateWidget(covariant CustomDropdownButton<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.valueInitial != widget.valueInitial) {
      final novoValor = widget.valueInitial;
      _fieldKey.currentState?.didChange(novoValor);

      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        final field = _fieldKey.currentState;
        if (field != null && field.value != novoValor) {
          field.didChange(novoValor);
        }
      });
    }
  }

  static const _radius = 11.0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final w = widget;

    return FormField(
      key: _fieldKey,
      initialValue: w.valueInitial,
      validator: w.obrigatorio ? _defaultValidator : null,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      builder: (field) {
        final temErro = field.hasError;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              padding: const EdgeInsets.symmetric(horizontal: 12),
              curve: Curves.easeOut,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(_radius),
                border: Border.all(
                  color: temErro ? AppColors.red : AppColors.border,
                ),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton(
                  value: field.value,
                  isExpanded: true,
                  items: w.itens,
                  onChanged: (v) {
                    field.didChange(v);
                    w.onChanged.call(v);
                  },
                  borderRadius: BorderRadius.circular(_radius),
                  hint: Text(
                    'Escolha uma opção',
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                  dropdownColor: Colors.white,
                  iconEnabledColor: colors.primary,
                ),
              ),
            ),
            if (temErro)
              Padding(
                padding: const EdgeInsets.only(top: 4, left: 4),
                child: Text(
                  field.errorText!,
                  style: Theme.of(
                    context,
                  ).textTheme.labelSmall?.copyWith(color: AppColors.red),
                ),
              ),
          ],
        );
      },
    );
  }
}
