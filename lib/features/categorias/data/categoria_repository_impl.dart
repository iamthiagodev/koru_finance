import 'package:koru_finance/core/database/daos/categorias_dao.dart';
import 'package:koru_finance/core/database/database.dart';
import 'package:koru_finance/core/exceptions/app_exception.dart';
import 'package:koru_finance/features/categorias/data/categoria_mapper.dart';
import 'package:koru_finance/features/categorias/domain/categoria.dart';
import 'package:koru_finance/features/categorias/domain/categoria_repository.dart';

class CategoriaRepositoryImpl extends CategoriaRepository {
  final CategoriasDao _dao;

  CategoriaRepositoryImpl({required CategoriasDao dao}) : _dao = dao;

  @override
  Future<int> salvar(Categoria entidade) {
    if (entidade.id == null) {
      return _dao.inserir(
        nome: entidade.nome,
        tipo: entidade.tipo,
        icone: entidade.icone,
        cor: entidade.cor.toString(),
      );
    }

    return _dao.atualizar(
      id: entidade.id!,
      nome: entidade.nome,
      tipo: entidade.tipo,
      icone: entidade.icone,
      cor: entidade.cor.toString(),
    );
  }

  @override
  Stream<List<Categoria>> watchPesquisarAtivas(String termo) {
    return _dao
        .watchPesquisarAtivas(termo: termo)
        .map((categorias) => categorias.map((e) => e.toDomain()).toList());
  }

  @override
  Future<Categoria?> buscarPorId(int id) async {
    final data = await _dao.buscarPorId(id);

    return data?.toDomain();
  }

  @override
  Future<void> excluir(int id) async {
    final data = await _buscarCategoriaData(id);
    await _dao.deletar(data.id);
  }

  @override
  Future<void> ativar(int id) async {
    final data = await _buscarCategoriaData(id);
    await _dao.atualizarStatus(data.id, true);
  }

  @override
  Future<void> desativar(int id) async {
    final data = await _buscarCategoriaData(id);
    await _dao.atualizarStatus(data.id, false);
  }

  Future<CategoriasTableData> _buscarCategoriaData(int id) async {
    final data = await _dao.buscarPorId(id);

    if (data == null) {
      throw NotFoundException('Categoria não encontrada.');
    }

    return data;
  }
}
