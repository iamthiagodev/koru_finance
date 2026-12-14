import 'package:flutter/material.dart';
import 'package:koru_finance/features/lancamentos/domain/lancamento.dart';

class LancamentoTile extends StatelessWidget {
  final Lancamento lancamento;
  final String? categoria;
  const LancamentoTile({super.key, required this.lancamento, this.categoria});

  @override
  Widget build(BuildContext context) {
    final l = lancamento;
    return ListTile(title: Text(l.descricao));
  }
}
