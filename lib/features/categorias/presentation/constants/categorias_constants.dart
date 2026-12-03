import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class IconeOpcao {
  final String key;
  final IconData icon;
  final String? semanticLabel;

  const IconeOpcao({required this.key, required this.icon, this.semanticLabel});
}

const List<IconeOpcao> opcoesIconeCategoriaDespesa = [
  IconeOpcao(key: 'bills', icon: LucideIcons.receipt, semanticLabel: 'Contas'),
  IconeOpcao(
    key: 'utilities',
    icon: LucideIcons.zap,
    semanticLabel: 'Energia e água',
  ),
  IconeOpcao(
    key: 'internet',
    icon: LucideIcons.wifi,
    semanticLabel: 'Internet e telefone',
  ),
  IconeOpcao(
    key: 'groceries',
    icon: LucideIcons.shoppingCart,
    semanticLabel: 'Mercado',
  ),
  IconeOpcao(key: 'fuel', icon: LucideIcons.fuel, semanticLabel: 'Combustível'),
  IconeOpcao(
    key: 'transport_public',
    icon: LucideIcons.bus,
    semanticLabel: 'Transporte público',
  ),
  IconeOpcao(key: 'pets', icon: Icons.pets_outlined, semanticLabel: 'Pets'),
  IconeOpcao(
    key: 'fitness',
    icon: LucideIcons.dumbbell,
    semanticLabel: 'Academia e esporte',
  ),
  IconeOpcao(
    key: 'pharmacy',
    icon: LucideIcons.pill,
    semanticLabel: 'Farmácia',
  ),
  IconeOpcao(key: 'travel', icon: LucideIcons.plane, semanticLabel: 'Viagens'),
  IconeOpcao(
    key: 'subscriptions',
    icon: LucideIcons.repeat,
    semanticLabel: 'Assinaturas',
  ),
  IconeOpcao(key: 'gifts', icon: LucideIcons.gift, semanticLabel: 'Presentes'),
  IconeOpcao(
    key: 'taxes',
    icon: LucideIcons.landmark,
    semanticLabel: 'Impostos e taxas',
  ),
  IconeOpcao(
    key: 'insurance',
    icon: LucideIcons.shield,
    semanticLabel: 'Seguros',
  ),
  IconeOpcao(
    key: 'personal_care',
    icon: LucideIcons.sparkles,
    semanticLabel: 'Cuidados pessoais',
  ),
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
    key: 'freelance',
    icon: LucideIcons.briefcase,
    semanticLabel: 'Freelance',
  ),
  IconeOpcao(
    key: 'bonus',
    icon: LucideIcons.award,
    semanticLabel: 'Bônus e comissão',
  ),
  IconeOpcao(
    key: 'dividends',
    icon: LucideIcons.coins,
    semanticLabel: 'Dividendos e rendimentos',
  ),
  IconeOpcao(
    key: 'rental_income',
    icon: LucideIcons.keyRound,
    semanticLabel: 'Aluguel',
  ),
  IconeOpcao(key: 'sales', icon: LucideIcons.tag, semanticLabel: 'Vendas'),
  IconeOpcao(
    key: 'refund',
    icon: LucideIcons.rotateCcw,
    semanticLabel: 'Reembolso',
  ),
  IconeOpcao(
    key: 'gift_income',
    icon: LucideIcons.gift,
    semanticLabel: 'Presente em dinheiro',
  ),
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
