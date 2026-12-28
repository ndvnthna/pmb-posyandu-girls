import 'package:flutter/material.dart';
import '../../theme.dart';
import 'beranda_screen.dart';
import 'grafik_screen.dart';
import 'jadwal_screen.dart';

/// Kerangka tampilan ibu: 3 tab di bawah (Beranda, Grafik, Jadwal).
class IbuShell extends StatefulWidget {
  const IbuShell({super.key});

  @override
  State<IbuShell> createState() => _IbuShellState();
}

class _IbuShellState extends State<IbuShell> {
  int _index = 0;

  void _go(int i) => setState(() => _index = i);

  @override
  Widget build(BuildContext context) {
    final pages = [
      BerandaScreen(onOpenGrafik: () => _go(1), onOpenJadwal: () => _go(2)),
      const GrafikScreen(),
      const JadwalScreen(),
    ];
    return Scaffold(
      body: IndexedStack(index: _index, children: pages),
      bottomNavigationBar: NavigationBar(
        height: 72,
        backgroundColor: Colors.white,
        indicatorColor: AppColors.mint,
        selectedIndex: _index,
        onDestinationSelected: _go,
        destinations: const [
          NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home, color: AppColors.primary),
              label: 'Beranda'),
          NavigationDestination(
              icon: Icon(Icons.show_chart),
              selectedIcon: Icon(Icons.show_chart, color: AppColors.primary),
              label: 'Grafik'),
          NavigationDestination(
              icon: Icon(Icons.event_outlined),
              selectedIcon: Icon(Icons.event, color: AppColors.primary),
              label: 'Jadwal'),
        ],
      ),
    );
  }
}
