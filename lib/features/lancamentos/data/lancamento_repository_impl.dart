import 'package:koru_finance/core/database/daos/lancamentos_dao.dart';
import 'package:koru_finance/core/database/database.dart';
import 'package:koru_finance/core/exceptions/app_exception.dart';
import 'package:koru_finance/features/lancamentos/data/lancamento_mapper.dart';
import 'package:koru_finance/features/lancamentos/domain/lancamento.dart';
import 'package:koru_finance/features/lancamentos/domain/lancamento_com_categoria.dart';
import 'package:koru_finance/features/lancamentos/domain/lancamento_repository.dart';

class LancamentoRepositoryImpl extends LancamentoRepository {
  final LancamentosDao _dao;

  LancamentoRepositoryImpl({required LancamentosDao dao}) : _dao = dao;

  @override
  Future<int> salvar(Lancamento l) {
    final id = l.id;

    if (id == null) {
      return _dao.inserir(
        categoriaId: l.categoriaId,
        descricao: l.descricao,
        tipo: l.tipo,
        valorCentavos: l.valorCentavos,
        data: l.data.toString(),
        observacao: l.observacao,
      );
    }
    return _dao.atualizar(
      id: id,
      categoriaId: l.categoriaId,
      descricao: l.descricao,
      tipo: l.tipo,
      valorCentavos: l.valorCentavos,
      data: l.data.toString(),
      observacao: l.observacao,
    );
  }

  @override
  Future<Lancamento?> buscarPorId(int id) async {
    final data = await _dao.buscarPorId(id);

    return data?.toDomain();
  }

  @override
  Future<void> deletar(int id) async {
    final data = await _buscarLancamentoData(id);
    await _dao.deletar(data.id);
  }

  @override
  Stream<List<LancamentoComCategoria>> watchPesquisarLancamentos(String termo) {
    return _dao.watchPesquisarLancamentos(termo: termo);
  }

  Future<LancamentosTableData> _buscarLancamentoData(int id) async {
    final data = await _dao.buscarPorId(id);

    if (data == null) {
      throw NotFoundException('Lançamento não encontrado');
    }

    return data;
  }
}
