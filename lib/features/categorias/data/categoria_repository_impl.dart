import 'package:koru_finance/core/database/daos/categorias_dao.dart';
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
      );
    }

    return _dao.atualizar(
      id: entidade.id!,
      nome: entidade.nome,
      tipo: entidade.tipo,
      icone: entidade.icone,
    );
  }

  @override
  Stream<List<Categoria>> watchAtivas() {
    return _dao.watchAtivas().map(
      (categorias) => categorias.map((e) => e.toDomain()).toList(),
    );
  }

  @override
  Future<Categoria?> buscarPorId(int id) async {
    final data = await _dao.buscarPorId(id);

    return data?.toDomain();
  }

  @override
  Future<void> excluir(int id) async {
    final data = await _dao.buscarPorId(id);

    if (data == null) {
      throw NotFoundException('Categoria não encontrada.');
    }
    await _dao.deletar(data.id);
  }

  @override
  Future<void> atualizarStatus(int id, bool ativa) async {
    final data = await _dao.buscarPorId(id);

    if (data == null) {
      throw NotFoundException('Categoria não encontrada.');
    }

    if (ativa) {
      await _dao.ativar(id);
    } else {
      await _dao.desativar(id);
    }
  }
}
