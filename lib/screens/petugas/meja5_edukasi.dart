import 'package:flutter/material.dart';
import '../../data/anak_store.dart';
import '../../theme.dart';
import '../../widgets/common.dart';

class Meja5Edukasi extends StatefulWidget {
  const Meja5Edukasi({super.key});

  @override
  State<Meja5Edukasi> createState() => _Meja5EdukasiState();
}

class _Meja5EdukasiState extends State<Meja5Edukasi> {
  static const _topik = [
    'Manfaat imunisasi (misalnya hepatitis B untuk apa)',
    'Efek setelah imunisasi (KIPI) dan kapan harus ke Puskesmas',
    'Jadwal imunisasi berikutnya',
    'Gizi, ASI, dan MPASI',
    'Cara membaca grafik pertumbuhan',
  ];
  late final List<bool> _checked = List.filled(_topik.length, false);

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: 'Meja 5 · Edukasi',
      subtitle: 'Centang yang sudah dijelaskan',
      backLabel: 'Alur 5 meja',
      bottom: PrimaryButton('Simpan dan selesai', onPressed: () {
        // TODO: simpan seluruh data meja 1-5 ke database.
        AnakStore.instance.pilih(null);
        Navigator.of(context).popUntil(ModalRoute.withName('alur'));
      }),
      children: [
        for (var i = 0; i < _topik.length; i++) ...[
          Material(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            child: CheckboxListTile(
              value: _checked[i],
              onChanged: (v) => setState(() => _checked[i] = v ?? false),
              title: Text(_topik[i], style: const TextStyle(fontSize: 14)),
              controlAffinity: ListTileControlAffinity.leading,
              activeColor: AppColors.primary,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14)),
            ),
          ),
          const Gap(10),
        ],
        const Gap(4),
        const TextFieldLabeled(
          label: 'Catatan untuk ibu (bahasa sederhana)',
          hint: 'Akan tampil di HP ibu',
          maxLines: 4,
        ),
      ],
    );
  }
}
