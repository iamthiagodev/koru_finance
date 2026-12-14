import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:koru_finance/app/theme/app_colors.dart';

class CustomTextFormField extends StatefulWidget {
  final TextEditingController controller;
  final List<TextInputFormatter>? inputFormatters;
  final String? hintText;
  final bool obrigatorio;
  final TextCapitalization textCapitalization;
  final TextInputAction? textInputAction;
  final TextInputType? keyBoardType;
  final int maxLines;

  final bool readOnly;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onTap;

  final Widget? prefix;
  final IconData? prefixIcon;
  final String? prefixText;

  const CustomTextFormField({
    super.key,
    required this.controller,
    this.hintText,
    this.prefix,
    this.prefixIcon,
    this.prefixText,
    this.textInputAction,
    this.maxLines = 1,
    this.keyBoardType,
    this.obrigatorio = false,
    this.textCapitalization = TextCapitalization.sentences,
    this.onChanged,
    this.onTap,
    this.readOnly = false,
    this.inputFormatters,
  });

  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  final GlobalKey<FormFieldState<String>> _fieldKey = GlobalKey();
  final FocusNode _focusNode = FocusNode();
  bool _temFoco = false;

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_syncController);
    _focusNode.addListener(_onFocusChange);
  }

  void _onFocusChange() {
    if (_temFoco != _focusNode.hasFocus) {
      setState(() {
        _temFoco = _focusNode.hasFocus;
      });
    }
  }

  static String? _defaultValidator(String? v) {
    if (v == null || v.trim().isEmpty) return 'Campo Obrigatório';
    return null;
  }

  void _syncController() {
    final field = _fieldKey.currentState;
    if (field != null && field.value != widget.controller.text) {
      field.didChange(widget.controller.text);
    }
  }

  TextInputAction _acao() =>
      widget.textInputAction ??
      (widget.maxLines == 1 ? TextInputAction.next : TextInputAction.newline);

  static const _radius = 11.0;

  @override
  void dispose() {
    widget.controller.removeListener(_syncController);
    _focusNode.removeListener(_onFocusChange);
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final w = widget;

    return FormField<String>(
      key: _fieldKey,
      initialValue: w.controller.text,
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
              curve: Curves.easeOut,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(_radius),
                border: Border.all(
                  color: temErro
                      ? AppColors.red
                      : _temFoco
                      ? AppColors.primary
                      : AppColors.border,
                ),
                boxShadow: _temFoco
                    ? [
                        const BoxShadow(
                          color: Color.fromRGBO(22, 163, 74, 0.08),
                          blurRadius: 14,
                          offset: Offset(0, 4),
                        ),
                      ]
                    : const [],
              ),
              child: TextField(
                style: const TextStyle(fontSize: 12),
                inputFormatters: w.inputFormatters,
                onChanged: (v) {
                  field.didChange(v);
                  w.onChanged?.call(v);
                },
                readOnly: w.readOnly,
                onTap: w.onTap,
                controller: w.controller,
                focusNode: _focusNode,
                textInputAction: _acao(),
                textCapitalization: w.textCapitalization,
                maxLines: w.maxLines,
                keyboardType: w.keyBoardType,
                textAlignVertical: w.maxLines == 1
                    ? TextAlignVertical.center
                    : TextAlignVertical.top,
                decoration: InputDecoration(
                  isDense: true,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  disabledBorder: InputBorder.none,
                  focusedErrorBorder: InputBorder.none,
                  errorBorder: InputBorder.none,
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 14,
                  ),
                  hintText: w.hintText,
                  floatingLabelBehavior: FloatingLabelBehavior.always,
                  prefix: w.prefix,
                  prefixIcon: w.prefixIcon != null
                      ? Icon(w.prefixIcon, size: 18)
                      : null,
                  prefixIconConstraints: const BoxConstraints(
                    minWidth: 36,
                    minHeight: 0,
                  ),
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
