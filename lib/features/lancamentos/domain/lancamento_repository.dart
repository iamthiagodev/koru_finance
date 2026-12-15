import 'package:koru_finance/features/lancamentos/domain/lancamento.dart';
import 'package:koru_finance/features/lancamentos/domain/lancamento_com_categoria.dart';

abstract class LancamentoRepository {
  Future<int> salvar(Lancamento lancamento);

  Stream<List<LancamentoComCategoria>> watchPesquisarLancamentos(String termo);

  Future<void> deletar(int id);

  Future<Lancamento?> buscarPorId(int id);
}
