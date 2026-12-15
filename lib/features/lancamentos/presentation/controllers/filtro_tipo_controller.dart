import 'package:koru_finance/features/lancamentos/presentation/pages/lancamentos_page.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'filtro_tipo_controller.g.dart';

@riverpod
class FiltroTipoController extends _$FiltroTipoController {
  @override
  FiltroTipo build() => FiltroTipo.todos;

  void alterar(FiltroTipo value) => state = value;
}
