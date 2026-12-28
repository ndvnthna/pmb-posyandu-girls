import 'package:flutter/material.dart';
import '../../widgets/common.dart';
import 'alur_screen.dart';
import 'meja5_edukasi.dart';

class Meja4Pengobatan extends StatefulWidget {
  const Meja4Pengobatan({super.key});

  @override
  State<Meja4Pengobatan> createState() => _Meja4PengobatanState();
}

class _Meja4PengobatanState extends State<Meja4Pengobatan> {
  static const _tindakLanjut = [
    'Tidak perlu',
    'Kontrol bulan depan',
    'Rujuk ke Puskesmas',
  ];
  String _pilihan = _tindakLanjut.first;

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: 'Meja 4 · Pengobatan',
      subtitle: 'Diisi oleh nakes',
      backLabel: 'Alur 5 meja',
      bottom: PrimaryButton('Lanjut ke Meja 5',
          onPressed: () => goToMeja(context, (_) => const Meja5Edukasi())),
      children: [
        const TextFieldLabeled(
            label: 'Keluhan', hint: 'Keluhan dari ibu', maxLines: 3),
        const Gap(14),
        const TextFieldLabeled(
            label: 'Penanganan', hint: 'Tindakan yang dilakukan', maxLines: 3),
        const Gap(14),
        const TextFieldLabeled(
            label: 'Obat / vitamin', hint: 'Nama dan aturan pakai'),
        const Gap(14),
        LabeledField(
          label: 'Tindak lanjut',
          child: DropdownButtonFormField<String>(
            value: _pilihan,
            items: [
              for (final t in _tindakLanjut)
                DropdownMenuItem(value: t, child: Text(t)),
            ],
            onChanged: (v) => setState(() => _pilihan = v ?? _pilihan),
          ),
        ),
        const Gap(14),
        const TextFieldLabeled(label: 'Nama nakes', hint: 'Nama petugas'),
      ],
    );
  }
}
