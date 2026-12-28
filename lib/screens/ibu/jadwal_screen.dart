import 'package:flutter/material.dart';
import '../../theme.dart';
import '../../widgets/common.dart';

enum _St { sudah, waktunya }

class JadwalScreen extends StatefulWidget {
  const JadwalScreen({super.key});

  @override
  State<JadwalScreen> createState() => _JadwalScreenState();
}

class _JadwalScreenState extends State<JadwalScreen> {
  // Simulasi saja. Untuk pengingat sungguhan, pakai flutter_local_notifications
  // (jadwal lokal) atau Firebase Cloud Messaging (push dari server).
  bool _pengingat = false;

  static const _rows = [
    ('Baru lahir', 'Hepatitis B (HB0)', _St.sudah),
    ('1 bulan', 'BCG, Polio 1, PCV 1', _St.sudah),
    ('2–3 bulan', 'DPT-HB-Hib 1–2, Polio 2–3, PCV 2', _St.sudah),
    ('4 bulan', 'DPT-HB-Hib 3, Polio 4, IPV 1', _St.sudah),
    ('9 bulan', 'Campak-Rubela 1, IPV 2', _St.sudah),
    ('12 bulan', 'PCV 3', _St.sudah),
    ('18 bulan', 'Campak-Rubela 2, DPT-HB-Hib 4', _St.waktunya),
  ];

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: 'Jadwal & Imunisasi',
      children: [
        AppCard(
          color: AppColors.primary,
          radius: 18,
          padding: const EdgeInsets.all(16),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('POSYANDU BULANAN BERIKUTNYA',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w700)),
              SizedBox(height: 4),
              Text('Sabtu, 9 Januari 2027',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w800)),
              SizedBox(height: 4),
              Text('08.00 · Lokasi: [tempat bulan ini]',
                  style: TextStyle(color: Colors.white, fontSize: 13)),
            ],
          ),
        ),
        const Gap(8),
        SizedBox(
          height: 48,
          child: OutlinedButton(
            onPressed: () => setState(() => _pengingat = !_pengingat),
            style: OutlinedButton.styleFrom(
              backgroundColor: _pengingat ? AppColors.primary : Colors.white,
              foregroundColor: _pengingat ? Colors.white : AppColors.primary,
              side: const BorderSide(color: AppColors.primary),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14)),
              textStyle:
                  const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
            ),
            child: Text(_pengingat
                ? 'Pengingat aktif (simulasi)'
                : 'Aktifkan pengingat imunisasi'),
          ),
        ),
        const Gap(8),
        for (final r in _rows) ...[
          AppCard(
            radius: 12,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(r.$1,
                          style: const TextStyle(
                              fontSize: 13, fontWeight: FontWeight.w800)),
                      Text(r.$2,
                          style: const TextStyle(
                              fontSize: 12, color: AppColors.muted)),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                r.$3 == _St.sudah
                    ? const StatusChip.ok('Sudah')
                    : const StatusChip.warn('Waktunya'),
              ],
            ),
          ),
          const Gap(8),
        ],
        const Text(
          'Status contoh. BCG dijadwalkan bersama karena satu vial dipakai untuk beberapa anak.',
          style: TextStyle(fontSize: 11, color: AppColors.muted),
        ),
      ],
    );
  }
}
