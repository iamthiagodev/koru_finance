import 'package:koru_finance/features/categorias/domain/categoria.dart';

abstract class CategoriaRepository {
  Future<int> salvar(Categoria entidade);

  Stream<List<Categoria>> watchAtivas();

  Future<Categoria?> buscarPorId(int id);

  Future<void> atualizarStatus(int id, bool ativa);

  Future<void> excluir(int id);
}
