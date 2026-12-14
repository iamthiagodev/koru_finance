import 'package:flutter/material.dart';
import 'package:koru_finance/features/categorias/presentation/constants/categorias_constants.dart';

class CategoriaUtills {
  static IconData resolverIconeCategoria(String? key) {
    final todas = [
      ...opcoesIconeCategoriaDespesa,
      ...opcoesIconeCategoriaReceitas,
    ];

    for (final item in todas) {
      if (item.key == key) return item.icon;
    }

    return Icons.error_outline;
  }
}
