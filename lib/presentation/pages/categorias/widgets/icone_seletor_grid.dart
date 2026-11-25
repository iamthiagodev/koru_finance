import 'package:flutter/material.dart';
import 'package:koru_finance/app/theme/app_colors.dart';
import 'package:koru_finance/presentation/pages/categorias/categorias_constants.dart';

class IconeSeletorGrid extends StatelessWidget {
  final List<IconeOpcao> opcoes;
  final String? selectedKey;
  final ValueChanged<String> onSelected;
  final Color activeColor;
  final Color activeBackgroundColor;
  final Color activeBorderColor;
  final int crossAxisCount;

  const IconeSeletorGrid({
    super.key,
    required this.opcoes,
    this.selectedKey,
    required this.onSelected,
    required this.activeColor,
    required this.activeBackgroundColor,
    required this.activeBorderColor,
    this.crossAxisCount = 4,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: opcoes.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: 9,
        mainAxisSpacing: 9,
        mainAxisExtent: 49,
      ),
      itemBuilder: (context, index) {
        final item = opcoes[index];
        final isSelected = item.key == selectedKey;

        return Material(
          color: isSelected ? activeBackgroundColor : Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(11),
            side: BorderSide(
              color: isSelected ? activeBorderColor : AppColors.border,
            ),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () {
              debugPrint('Ícone selecionado: ${item.key}');
              onSelected(item.key);
            },
            child: Center(
              child: Icon(
                item.icon,
                size: 21,
                semanticLabel: item.semanticLabel,
                color: isSelected ? activeColor : AppColors.muted,
              ),
            ),
          ),
        );
      },
    );
  }
}
