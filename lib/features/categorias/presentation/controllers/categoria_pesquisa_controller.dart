import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'categoria_pesquisa_controller.g.dart';

@riverpod
class CategoriaPesquisaController extends _$CategoriaPesquisaController {
  @override
  String build() => '';

  void pesquisar(String termo) {
    state = termo;
  }

  void limpar() {
    state = '';
  }
}
