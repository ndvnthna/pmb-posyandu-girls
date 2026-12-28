import 'package:flutter/material.dart';
import '../../theme.dart';
import '../../widgets/common.dart';
import 'alur_screen.dart';
import 'meja4_pengobatan.dart';

enum _Status { belum, normal, periksa }

class Meja3Pemeriksaan extends StatefulWidget {
  const Meja3Pemeriksaan({super.key});

  @override
  State<Meja3Pemeriksaan> createState() => _Meja3PemeriksaanState();
}

class _Meja3PemeriksaanState extends State<Meja3Pemeriksaan> {
  static const _bagian = [
    ('Kepala & wajah', 'Inspeksi, palpasi'),
    ('Mata, telinga, mulut', 'Inspeksi'),
    ('Leher', 'Inspeksi, palpasi'),
    ('Dada: jantung & paru', 'Inspeksi, palpasi, perkusi, auskultasi'),
    ('Perut', 'Inspeksi, auskultasi, perkusi, palpasi'),
    ('Tangan, kaki, kulit', 'Inspeksi, palpasi'),
  ];

  late final List<_Status> _status =
      List.filled(_bagian.length, _Status.belum);

  void _next(int i) => setState(() {
        _status[i] = _Status.values[(_status[i].index + 1) % 3];
      });

  (String, Color, Color) _look(_Status s) => switch (s) {
        _Status.belum => (
            'Belum dicek',
            AppColors.neutralChip,
            AppColors.neutralChipText
          ),
        _Status.normal => ('Normal', AppColors.mint, AppColors.primaryDark),
        _Status.periksa => (
            'Perlu dicek',
            AppColors.salmon,
            AppColors.salmonText
          ),
      };

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: 'Meja 3 · Head to Toe',
      subtitle: 'Ketuk status untuk mengubah',
      backLabel: 'Alur 5 meja',
      bottom: PrimaryButton('Lanjut ke Meja 4',
          onPressed: () =>
              goToMeja(context, (_) => const Meja4Pengobatan())),
      children: [
        for (var i = 0; i < _bagian.length; i++) ...[
          _row(i),
          const Gap(8),
        ],
        const Gap(4),
        const TextFieldLabeled(
            label: 'Temuan', hint: 'Tulis temuan pemeriksaan', maxLines: 3),
      ],
    );
  }

  Widget _row(int i) {
    final (label, bg, fg) = _look(_status[i]);
    return AppCard(
      radius: 14,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(_bagian[i].$1,
                    style: const TextStyle(
                        fontSize: 14, fontWeight: FontWeight.w800)),
                Text(_bagian[i].$2,
                    style:
                        const TextStyle(fontSize: 12, color: AppColors.muted)),
              ],
            ),
          ),
          const SizedBox(width: 10),
          SizedBox(
            width: 110,
            height: 44,
            child: TextButton(
              onPressed: () => _next(i),
              style: TextButton.styleFrom(
                backgroundColor: bg,
                foregroundColor: fg,
                shape: const StadiumBorder(),
                textStyle:
                    const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
              ),
              child: Text(label),
            ),
          ),
        ],
      ),
    );
  }
}
