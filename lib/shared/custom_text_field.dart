import 'package:flutter/material.dart';
import 'package:koru_finance/app/theme/app_colors.dart';

class CustomTextField extends StatefulWidget {
  final TextEditingController? controller;
  final String? hintText;
  final TextCapitalization textCapitalization;
  const CustomTextField({
    super.key,
    required this.controller,
    this.hintText,
    this.textCapitalization = TextCapitalization.sentences,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  final FocusNode _focusNode = FocusNode();
  bool _temFoco = false;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_onFocusChange);
  }

  void _onFocusChange() {
    if (_temFoco != _focusNode.hasFocus) {
      setState(() {
        _temFoco = _focusNode.hasFocus;
      });
    }
  }

  @override
  void dispose() {
    _focusNode.removeListener(_onFocusChange);
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      curve: Curves.easeOut,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(11),
        border: Border.all(
          color: _temFoco ? AppColors.green : AppColors.border,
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
        controller: widget.controller,
        focusNode: _focusNode,
        textCapitalization: widget.textCapitalization,
        decoration: InputDecoration(hintText: widget.hintText),
      ),
    );
  }
}
