import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

class IconeOpcao {
  final String key;
  final IconData icon;
  final String? semanticLabel;

  const IconeOpcao({required this.key, required this.icon, this.semanticLabel});
}

const List<IconeOpcao> opcoesIconeCategoriaDespesa = [
  IconeOpcao(
    key: 'food',
    icon: LucideIcons.utensils,
    semanticLabel: 'Alimentação',
  ),
  IconeOpcao(key: 'car', icon: LucideIcons.car, semanticLabel: 'Transporte'),
  IconeOpcao(key: 'house', icon: LucideIcons.home, semanticLabel: 'Moradia'),
  IconeOpcao(
    key: 'health',
    icon: LucideIcons.heartPulse,
    semanticLabel: 'Saúde',
  ),
  IconeOpcao(key: 'fun', icon: LucideIcons.ferrisWheel, semanticLabel: 'Lazer'),
  IconeOpcao(
    key: 'education',
    icon: LucideIcons.graduationCap,
    semanticLabel: 'Educação',
  ),
  IconeOpcao(
    key: 'shopping',
    icon: LucideIcons.shoppingBag,
    semanticLabel: 'Compras',
  ),
  IconeOpcao(
    key: 'services',
    icon: Icons.work_outline,
    semanticLabel: 'Serviços',
  ),
  IconeOpcao(key: 'other', icon: Icons.more_horiz, semanticLabel: 'Outro'),
];

const List<IconeOpcao> opcoesIconeCategoriaReceitas = [
  IconeOpcao(
    key: 'salary',
    icon: LucideIcons.wallet2,
    semanticLabel: 'Salário',
  ),
  IconeOpcao(
    key: 'trendUp',
    icon: Icons.monetization_on_outlined,
    semanticLabel: 'Renda Extra',
  ),
  IconeOpcao(
    key: 'investiment',
    icon: LucideIcons.pieChart,
    semanticLabel: 'Investimentos',
  ),
  IconeOpcao(key: 'other', icon: Icons.more_horiz, semanticLabel: 'Outro'),
];
