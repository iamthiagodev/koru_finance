import 'package:flutter/material.dart';
import 'package:koru_finance/app/theme/app_colors.dart';

class CategoriaCard extends StatelessWidget {
  final bool isDespesa;
  final String title;
  final IconData icone;
  final String subtitle;

  final double height;
  final double width;

  const CategoriaCard({
    super.key,
    this.height = 45,
    this.width = 45,
    this.isDespesa = false,
    required this.title,
    required this.subtitle,
    required this.icone,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 14, left: 5, right: 5, bottom: 10),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(13),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          Container(
            height: 45,
            width: 45,
            decoration: BoxDecoration(
              color: isDespesa ? AppColors.redLight : AppColors.greenLight,
              borderRadius: BorderRadius.circular(13),
            ),
            child: Icon(
              icone,
              color: isDespesa ? AppColors.red : AppColors.greennDark,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(
              fontSize: 10,
              overflow: TextOverflow.ellipsis,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 2),
          Text(subtitle, style: const TextStyle(fontSize: 8)),
        ],
      ),
    );
  }
}
