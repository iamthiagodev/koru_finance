import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'lancamento_pesquisa_controller.g.dart';

@riverpod
class LancamentoPesquisaController extends _$LancamentoPesquisaController {
  @override
  String build() => '';

  void pesquisar(String termo) => state = termo;

  void limpar() => state = '';
}
