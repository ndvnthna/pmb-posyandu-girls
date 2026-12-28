import 'package:flutter/material.dart';
import '../../theme.dart';
import '../../widgets/common.dart';
import 'vaksin_screen.dart';

class BerandaScreen extends StatelessWidget {
  final VoidCallback onOpenGrafik;
  final VoidCallback onOpenJadwal;
  const BerandaScreen(
      {super.key, required this.onOpenGrafik, required this.onOpenJadwal});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Header hijau
          Container(
            width: double.infinity,
            padding: EdgeInsets.fromLTRB(
                20, MediaQuery.of(context).padding.top + 20, 20, 24),
            decoration: const BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Posyandu [Nama Posyandu]',
                    style: TextStyle(color: Colors.white, fontSize: 14)),
                SizedBox(height: 4),
                Text('Halo, Bunda Sari',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.w800)),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                AppCard(
                  radius: 20,
                  padding: const EdgeInsets.all(18),
                  shadow: true,
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 52,
                            height: 52,
                            alignment: Alignment.center,
                            decoration: const BoxDecoration(
                                color: AppColors.mint, shape: BoxShape.circle),
                            child: const Text('A',
                                style: TextStyle(
                                    color: AppColors.primary,
                                    fontWeight: FontWeight.w800,
                                    fontSize: 20)),
                          ),
                          const SizedBox(width: 12),
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Aisyah',
                                    style: TextStyle(
                                        fontSize: 17,
                                        fontWeight: FontWeight.w800)),
                                Text('18 bulan · Perempuan',
                                    style: TextStyle(
                                        fontSize: 13, color: AppColors.muted)),
                              ],
                            ),
                          ),
                          const StatusChip.ok('Gizi baik'),
                        ],
                      ),
                      const Gap(14),
                      const Row(
                        children: [
                          Expanded(child: _Stat('Berat', '10,4 kg')),
                          SizedBox(width: 8),
                          Expanded(child: _Stat('Tinggi', '80 cm')),
                          SizedBox(width: 8),
                          Expanded(child: _Stat('L. Kepala', '46 cm')),
                        ],
                      ),
                    ],
                  ),
                ),
                const Gap(18),
                AppCard(
                  color: AppColors.salmon,
                  radius: 20,
                  padding: const EdgeInsets.all(18),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('JADWAL BERIKUTNYA',
                          style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: AppColors.salmonText)),
                      SizedBox(height: 6),
                      Text('Sabtu, 9 Januari 2027',
                          style: TextStyle(
                              fontSize: 17, fontWeight: FontWeight.w800)),
                      SizedBox(height: 6),
                      Text('08.00 – 11.00 · Balai RW 05',
                          style:
                              TextStyle(fontSize: 14, color: AppColors.muted)),
                    ],
                  ),
                ),
                const Gap(18),
                const Text('Menu',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
                const Gap(12),
                Row(
                  children: [
                    Expanded(
                      child: _MenuTile(
                        icon: Icons.show_chart,
                        label: 'Tumbuh Kembang',
                        onTap: onOpenGrafik,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _MenuTile(
                        icon: Icons.verified_user_outlined,
                        label: 'Imunisasi',
                        onTap: onOpenJadwal,
                      ),
                    ),
                  ],
                ),
                const Gap(12),
                _InfoTile(
                  title: 'Vaksin ini untuk apa?',
                  subtitle: 'Penjelasan singkat dan efek setelah imunisasi',
                  onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const VaksinScreen())),
                ),
                const Gap(18),
                const Text(
                  'Buku KIA digital: data tetap tersimpan walau buku lupa dibawa atau rusak.',
                  style: TextStyle(fontSize: 13, color: AppColors.muted, height: 1.5),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  final String label, value;
  const _Stat(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
          color: AppColors.bg, borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: const TextStyle(fontSize: 12, color: AppColors.muted)),
          Text(value,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
        ],
      ),
    );
  }
}

class _MenuTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _MenuTile(
      {required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, size: 28, color: AppColors.primary),
              const SizedBox(height: 8),
              Text(label,
                  style: const TextStyle(
                      fontSize: 14, fontWeight: FontWeight.w800)),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  final String title, subtitle;
  final VoidCallback onTap;
  const _InfoTile(
      {required this.title, required this.subtitle, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: SizedBox(
            width: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontSize: 14, fontWeight: FontWeight.w800)),
                const SizedBox(height: 4),
                Text(subtitle,
                    style: const TextStyle(
                        fontSize: 13, color: AppColors.muted)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
