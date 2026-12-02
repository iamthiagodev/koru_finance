import 'package:koru_finance/core/database/database.dart';
import 'package:koru_finance/features/categorias/domain/categoria.dart';

extension CategoriaMapper on CategoriasTableData {
  Categoria toDomain() {
    return Categoria(
      id: id,
      nome: nome,
      tipo: tipo,
      icone: icone,
      ativa: ativa,
      criadoEm: criadoEm,
    );
  }
}
