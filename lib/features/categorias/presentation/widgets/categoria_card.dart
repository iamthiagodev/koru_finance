import 'package:flutter/material.dart';
import 'package:koru_finance/app/theme/app_colors.dart';

class CategoriaCard extends StatelessWidget {
  final bool isDespesa;
  final String title;
  final IconData icone;
  final VoidCallback? onTap;

  const CategoriaCard({
    super.key,
    this.isDespesa = false,
    this.onTap,
    required this.title,
    required this.icone,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      color: Colors.white,
      elevation: 0,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: AppColors.border),
      ),
      child: ListTile(
        onTap: onTap,
        dense: true,
        minTileHeight: 56,
        horizontalTitleGap: 12,
        contentPadding: const EdgeInsets.symmetric(horizontal: 12),
        leading: Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: isDespesa ? AppColors.redLight : AppColors.greenLight,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(
            icone,
            size: 19,
            color: isDespesa ? AppColors.red : AppColors.green,
          ),
        ),
        title: Text(
          title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
        trailing: onTap != null
            ? const Icon(Icons.chevron_right, size: 20, color: AppColors.muted)
            : null,
      ),
    );
  }
}
