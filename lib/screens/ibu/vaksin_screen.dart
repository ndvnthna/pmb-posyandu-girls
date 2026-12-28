import 'package:flutter/material.dart';
import '../../theme.dart';
import '../../widgets/common.dart';

class VaksinScreen extends StatelessWidget {
  const VaksinScreen({super.key});

  static const _vaksin = [
    ('Hepatitis B', 'Mencegah hepatitis B dan kanker hati.'),
    ('BCG', 'Mencegah tuberkulosis (TBC).'),
    ('Polio', 'Mencegah penyakit polio.'),
    ('DPT-HB-Hib',
        'Mencegah difteri, batuk rejan, tetanus, hepatitis B, dan infeksi Hib.'),
    ('Campak-Rubela', 'Mencegah campak dan rubela. Mulai usia 9 bulan.'),
  ];

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: 'Vaksin ini untuk apa?',
      backLabel: 'Beranda',
      children: [
        for (final v in _vaksin) ...[
          AppCard(
            radius: 14,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(v.$1,
                    style: const TextStyle(
                        fontSize: 15, fontWeight: FontWeight.w800)),
                const SizedBox(height: 2),
                Text(v.$2, style: const TextStyle(fontSize: 13, height: 1.5)),
              ],
            ),
          ),
          const Gap(10),
        ],
        const AppCard(
          color: AppColors.amber,
          radius: 14,
          child: Text.rich(
            TextSpan(children: [
              TextSpan(
                  text: 'Setelah imunisasi\n',
                  style: TextStyle(fontWeight: FontWeight.w800)),
              TextSpan(
                  text:
                      'Bisa muncul demam, nyeri, merah, atau bengkak di bekas suntikan. Jika berat atau Ibu khawatir, segera hubungi bidan atau Puskesmas.'),
            ]),
            style:
                TextStyle(fontSize: 13, height: 1.5, color: AppColors.amberText),
          ),
        ),
      ],
    );
  }
}
