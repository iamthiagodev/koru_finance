import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:koru_finance/app/routes_name.dart';
import 'package:koru_finance/features/lancamentos/presentation/pages/cadastro_lancamento_page.dart';
import 'package:koru_finance/shared/app_bottom_navigation_bar.dart';
import 'package:koru_finance/features/categorias/presentation/page/cadastro_categoria_page.dart';
import 'package:koru_finance/features/categorias/presentation/page/categorias_page.dart';
import 'package:koru_finance/features/contas/contas_page.dart';
import 'package:koru_finance/features/home/home_page.dart';
import 'package:koru_finance/features/lancamentos/presentation/pages/lancamentos_page.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>();

final router = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: '/home',
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) =>
          AppBottomNavigationBar(navigationShell: navigationShell),
      branches: _rotasBottomNavigation,
    ),
    ..._rotasPadrao,
  ],
);

final _rotasPadrao = [
  GoRoute(
    path: '/categorias/nova',
    name: AppRotas.cadastroCategoria,
    builder: (context, state) {
      return const CadastroCategoria(id: null);
    },
  ),
  GoRoute(
    path: '/categorias/:id',
    name: AppRotas.editarCategoria,
    builder: (context, state) {
      final int? id = int.tryParse(state.pathParameters['id'] ?? '');
      return CadastroCategoria(id: id);
    },
  ),

  GoRoute(
    path: '/lancamentos/novo',
    name: AppRotas.cadastroLancamento,
    builder: (context, state) {
      return const CadastroLancamentoPage(id: null);
    },
  ),
  GoRoute(
    path: '/lancamentos/:id',
    name: AppRotas.editarLancamento,
    builder: (context, state) {
      final int? id = int.tryParse(state.pathParameters['id'] ?? '');
      return CadastroLancamentoPage(id: id);
    },
  ),
];

final _rotasBottomNavigation = [
  StatefulShellBranch(
    routes: [
      GoRoute(path: '/home', builder: (context, state) => const HomePage()),
    ],
  ),
  StatefulShellBranch(
    routes: [
      GoRoute(
        path: '/lancamentos',
        builder: (context, state) => const LancamentosPage(),
      ),
    ],
  ),
  StatefulShellBranch(
    routes: [
      GoRoute(path: '/contas', builder: (context, state) => const ContasPage()),
    ],
  ),
  StatefulShellBranch(
    routes: [
      GoRoute(
        path: '/categorias',
        name: AppRotas.categorias,
        builder: (context, state) => const CategoriasPage(),
      ),
    ],
  ),
];
