import 'package:flutter/material.dart';
import 'package:koru_finance/app/theme/app_colors.dart';

class CustomChoiceChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final Color? selectedColor;
  final Color borderColor;
  final Color? textColor;
  final Color? unselectedBorderColor;
  final double height;
  final IconData? icone;
  final ValueChanged<bool>? onSelected;

  const CustomChoiceChip({
    super.key,
    required this.label,
    required this.isSelected,
    this.onSelected,
    this.selectedColor,
    this.borderColor = AppColors.border,
    this.textColor,
    this.unselectedBorderColor,
    this.height = 43,
    this.icone,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveBorderColor = isSelected
        ? borderColor
        : (unselectedBorderColor ?? AppColors.border);

    final effectiveTextColor = isSelected
        ? (textColor ?? AppColors.muted)
        : AppColors.muted;

    return SizedBox(
      height: height,
      child: ChoiceChip(
        label: Center(
          child: Row(
            spacing: 7,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icone != null) ...[
                Icon(icone, color: effectiveTextColor, size: 16),
              ],
              Text(label, maxLines: 1, overflow: TextOverflow.ellipsis),
            ],
          ),
        ),
        backgroundColor: Colors.white,
        labelPadding: const EdgeInsets.symmetric(horizontal: 10),
        padding: EdgeInsets.zero,
        selected: isSelected,
        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
        showCheckmark: false,
        labelStyle: TextStyle(
          color: effectiveTextColor,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
        onSelected: onSelected,
        selectedColor: selectedColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(11),
          side: BorderSide(
            color: effectiveBorderColor,
            width: isSelected ? 2 : 1,
          ),
        ),
      ),
    );
  }
}
