import 'package:flutter/material.dart';
import 'screens/ibu/ibu_shell.dart';
import 'screens/petugas/alur_screen.dart';
import 'theme.dart';
import 'widgets/common.dart';

void main() => runApp(const PosyanduApp());

class PosyanduApp extends StatelessWidget {
  const PosyanduApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Posyandu',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(),
      home: const RoleScreen(),
    );
  }
}

/// Layar sementara untuk memilih peran. Ganti dengan login sungguhan nanti.
class RoleScreen extends StatelessWidget {
  const RoleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Spacer(),
              const Text('Posyandu',
                  style: TextStyle(fontSize: 32, fontWeight: FontWeight.w800)),
              const Gap(8),
              const Text('Pilih peran untuk melihat tampilan',
                  style: TextStyle(color: AppColors.muted)),
              const Gap(24),
              PrimaryButton('Saya Ibu / Orang Tua', onPressed: () {
                Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const IbuShell()));
              }),
              const Gap(12),
              PrimaryButton('Saya Kader / Nakes', onPressed: () {
                Navigator.of(context).push(MaterialPageRoute(
                    settings: const RouteSettings(name: 'alur'),
                    builder: (_) => const AlurScreen()));
              }),
              const Spacer(flex: 2),
            ],
          ),
        ),
      ),
    );
  }
}
