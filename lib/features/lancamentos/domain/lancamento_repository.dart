import 'package:koru_finance/features/lancamentos/domain/lancamento.dart';

abstract class LancamentoRepository {
  Future<int> salvar(Lancamento lancamento);

  Stream<List<Lancamento>> watchPesquisarLancamentos(String termo);

  Future<void> deletar(int id);

  Future<Lancamento?> buscarPorId(int id);
}
