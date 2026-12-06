import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:koru_finance/app/theme/app_colors.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class AppBottomNavigationBar extends StatelessWidget {
  const AppBottomNavigationBar({
    super.key,
    required StatefulNavigationShell navigationShell,
  }) : _navigationShell = navigationShell;

  final StatefulNavigationShell _navigationShell;

  static const _destinos = [
    (icone: LucideIcons.home, rotulo: 'Início'),
    (icone: LucideIcons.receipt, rotulo: 'Lançamentos'),
    (icone: LucideIcons.creditCard, rotulo: 'Contas'),
    (icone: LucideIcons.layoutGrid, rotulo: 'Categorias'),
  ];

  void _aoSelecionarDestino(int index) {
    _navigationShell.goBranch(
      index,
      initialLocation: index == _navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    final cores = Theme.of(context).colorScheme;
    final atual = _navigationShell.currentIndex;

    final primary = cores.primary;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarColor: primary,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(
        body: _navigationShell,
        bottomNavigationBar: ColoredBox(
          color: primary,
          child: SafeArea(
            top: false,
            child: CurvedNavigationBar(
              index: atual,
              height: 64,
              color: primary,
              buttonBackgroundColor: primary,
              backgroundColor: AppColors.bg,
              animationCurve: Curves.easeOutCubic,
              animationDuration: const Duration(milliseconds: 350),
              onTap: _aoSelecionarDestino,
              items: [
                for (var i = 0; i < _destinos.length; i++)
                  Semantics(
                    label: _destinos[i].rotulo,
                    selected: i == atual,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          _destinos[i].icone,
                          size: 24,
                          color: i == atual ? cores.onPrimary : Colors.white,
                        ),
                        if (i != atual)
                          ExcludeSemantics(
                            child: Text(
                              _destinos[i].rotulo,
                              maxLines: 1,
                              textScaler: TextScaler.noScaling,
                              style: const TextStyle(
                                fontSize: 10,
                                color: Colors.white,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
