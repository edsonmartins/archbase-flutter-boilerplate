import 'package:archbase_flutter/archbase_flutter.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../bootstrap/app_services.dart';
import '../../router/app_router.dart';
import '../dashboard/dashboard_page.dart';
import '../item/item_list_page.dart';

/// Shell principal pós-login com bottom nav. Mantém as 3 tabs vivas
/// (preserva scroll/state) usando IndexedStack.
class HomeShell extends StatefulWidget {
  const HomeShell({super.key, required this.services});

  final AppServices services;

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;

  static const _tabs = [
    ArchbaseFloatingNavBarItem(icon: LucideIcons.layoutDashboard, label: 'Início'),
    ArchbaseFloatingNavBarItem(icon: LucideIcons.box, label: 'Itens'),
    ArchbaseFloatingNavBarItem(icon: LucideIcons.settings, label: 'Ajustes'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: IndexedStack(
        index: _index,
        children: [
          const DashboardPage(),
          const ItemListPage(),
          // Settings é uma rota separada por quê? Usuário pode querer
          // entrar em "Ajustes" via deep link. Aqui no shell, abrimos
          // a mesma tela embedded.
          _SettingsTabWrapper(services: widget.services),
        ],
      ),
      bottomNavigationBar: ArchbaseFloatingNavBar(
        items: _tabs,
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
      ),
    );
  }
}

class _SettingsTabWrapper extends StatelessWidget {
  const _SettingsTabWrapper({required this.services});

  final AppServices services;

  @override
  Widget build(BuildContext context) {
    return ArchbaseSettingsScreen(
      themeController: services.themeController,
      appName: 'Archbase Starter',
      appVersion: '1.0.0',
      onLogout: () async {
        await services.auth.logout();
        if (context.mounted) {
          Navigator.of(context).pushNamedAndRemoveUntil(
            AppRouter.login,
            (_) => false,
          );
        }
      },
    );
  }
}
