import 'package:flutter/material.dart';
import 'package:koru_finance/app/theme/app_colors.dart';

class CustomSearchBar extends StatefulWidget {
  final TextEditingController _controller;
  final ValueChanged<String>? onChanged;
  final VoidCallback onPressed;
  final String hintText;

  const CustomSearchBar({
    super.key,
    this.hintText = 'Pesquisar',
    this.onChanged,
    required this.onPressed,
    required TextEditingController controller,
  }) : _controller = controller;

  @override
  State<CustomSearchBar> createState() => _CustomSearchBarState();
}

class _CustomSearchBarState extends State<CustomSearchBar> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SearchBar(
      controller: widget._controller,
      hintText: widget.hintText,
      onChanged: widget.onChanged,
      leading: const Icon(Icons.search),
      padding: const WidgetStatePropertyAll(
        EdgeInsets.symmetric(horizontal: 16),
      ),
      elevation: const WidgetStatePropertyAll(1),
      shape: WidgetStatePropertyAll(
        RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(12),
          side: const BorderSide(color: AppColors.border),
        ),
      ),
      surfaceTintColor: const WidgetStatePropertyAll(Colors.white),
      backgroundColor: const WidgetStatePropertyAll(Colors.white),
      hintStyle: WidgetStatePropertyAll(
        theme.textTheme.titleSmall?.copyWith(
          color: AppColors.muted.withValues(alpha: 0.5),
        ),
      ),
      trailing: [
        if (widget._controller.text.isNotEmpty)
          IconButton(
            onPressed: widget.onPressed,
            icon: const Icon(Icons.close),
          ),
      ],
    );
  }
}
