import 'package:koru_finance/core/database/daos/lancamentos_dao.dart';
import 'package:koru_finance/features/lancamentos/data/lancamento_repository_impl.dart';
import 'package:koru_finance/features/lancamentos/domain/lancamento.dart';
import 'package:koru_finance/features/lancamentos/domain/lancamento_com_categoria.dart';
import 'package:koru_finance/features/lancamentos/domain/lancamento_repository.dart';
import 'package:koru_finance/features/lancamentos/presentation/controllers/lancamento_pesquisa_controller.dart';
import 'package:koru_finance/shared/enums/tipo_lancamento.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'lancamento_providers.g.dart';

@riverpod
LancamentoRepository lancamentoRepository(Ref ref) {
  return LancamentoRepositoryImpl(dao: ref.watch(lancamentoDaoProvider));
}

@riverpod
Future<bool> lancamentoPossuiCategoria(Ref ref, int categoriaId) async {
  final dao = ref.read(lancamentoDaoProvider);

  return dao.possuiLancamentosPorCategoria(categoriaId);
}

@riverpod
Stream<List<LancamentoComCategoria>> lancamentosFiltrados(
  Ref ref,
  TipoLancamento? tipo,
) {
  final termo = ref.watch(lancamentoPesquisaControllerProvider);

  final repo = ref.watch(lancamentoRepositoryProvider);

  if (tipo != null) {
    return repo
        .watchPesquisarLancamentos(termo)
        .map(
          (lancamentos) => lancamentos
              .where(
                (l) =>
                    l.lancamento.tipo.toLowerCase() == tipo.name.toLowerCase(),
              )
              .toList(),
        );
  }

  return repo.watchPesquisarLancamentos(termo);
}
