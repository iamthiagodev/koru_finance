import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:koru_finance/app/routes_name.dart';
import 'package:koru_finance/shared/show_snackbar.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class AppBottomNavigationBar extends StatelessWidget {
  const AppBottomNavigationBar({
    super.key,
    required StatefulNavigationShell navigationShell,
  }) : _navigationShell = navigationShell;

  final StatefulNavigationShell _navigationShell;

  void _aoSelecionarDestino(int index) {
    _navigationShell.goBranch(
      index,
      initialLocation: index == _navigationShell.currentIndex,
    );
  }

  void _aoClicarBotao(BuildContext context, int index) async {
    if (index == 3) {
      final salvou = await context.pushNamed<bool>(AppRotas.cadastroCategoria);

      if (!context.mounted) return;

      if (salvou == true) {
        showSnackBar('Categoria salva com sucesso.', context);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _navigationShell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _navigationShell.currentIndex,
        onDestinationSelected: _aoSelecionarDestino,
        destinations: [
          const NavigationDestination(
            icon: Icon(LucideIcons.home),
            label: 'Inicio',
          ),
          const NavigationDestination(
            icon: Icon(LucideIcons.receipt),
            label: 'Lançamentos',
          ),
          const NavigationDestination(
            icon: Icon(LucideIcons.creditCard),
            label: 'Contas',
          ),
          const NavigationDestination(
            icon: Icon(LucideIcons.layoutGrid, fontWeight: FontWeight.w300),
            label: 'Categorias',
          ),
        ],
      ),
      floatingActionButton: SizedBox(
        width: 52,
        height: 52,
        child: FloatingActionButton(
          onPressed: () =>
              _aoClicarBotao(context, _navigationShell.currentIndex),
          tooltip: 'Adicionar',
          child: const Icon(Icons.add, size: 24),
        ),
      ),
    );
  }
}
