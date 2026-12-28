import 'package:flutter/material.dart';
import '../../theme.dart';
import '../../widgets/common.dart';
import '../../widgets/growth_chart.dart';

class GrafikScreen extends StatelessWidget {
  const GrafikScreen({super.key});

  // Data contoh. Ganti dengan data dari server/database.
  static const _riwayat = [
    ('Des 2026', '10,4 kg · 80 cm'),
    ('Nov 2026', '10,1 kg · 79 cm'),
    ('Okt 2026', '9,9 kg · 78 cm'),
  ];

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: 'Tumbuh Kembang',
      subtitle: 'Aisyah · 18 bulan',
      children: [
        AppCard(
          radius: 20,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text('Berat badan menurut umur (kg)',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800)),
              Gap(10),
              GrowthChart(
                config: GrowthChartConfig.beratIbu,
                semanticsLabel:
                    'Ilustrasi grafik berat badan naik dari usia 13 sampai 18 bulan, berada di zona hijau',
              ),
              Gap(10),
              Text(
                'Hijau: baik. Kuning: waspada. Garis merah: BGM. Ilustrasi, zona asli mengikuti KMS.',
                style: TextStyle(fontSize: 12, color: AppColors.muted),
              ),
            ],
          ),
        ),
        const Gap(16),
        const Text('Riwayat penimbangan',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
        const Gap(16),
        AppCard(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          child: Column(
            children: [
              for (var i = 0; i < _riwayat.length; i++)
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  decoration: BoxDecoration(
                    border: i < _riwayat.length - 1
                        ? const Border(
                            bottom: BorderSide(color: AppColors.divider))
                        : null,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(_riwayat[i].$1, style: const TextStyle(fontSize: 14)),
                      Text(_riwayat[i].$2,
                          style: const TextStyle(
                              fontSize: 14, fontWeight: FontWeight.w800)),
                    ],
                  ),
                ),
            ],
          ),
        ),
        const Gap(16),
        const AppCard(
          color: AppColors.mint,
          child: Text.rich(
            TextSpan(children: [
              TextSpan(
                  text: 'Catatan kader: ',
                  style: TextStyle(fontWeight: FontWeight.w800)),
              TextSpan(
                  text:
                      'Berat naik dari bulan lalu. Lanjutkan makanan bergizi seimbang.'),
            ]),
            style: TextStyle(fontSize: 14, height: 1.5),
          ),
        ),
      ],
    );
  }
}
