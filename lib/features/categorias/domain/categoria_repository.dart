import 'package:koru_finance/features/categorias/domain/categoria.dart';

abstract class CategoriaRepository {
  Future<int> salvar(Categoria entidade);

  Stream<List<Categoria>> watchPesquisarAtivas(String termo);

  Future<Categoria?> buscarPorId(int id);

  Future<void> desativar(int id);

  Future<void> ativar(int id);

  Future<void> excluir(int id);
}
