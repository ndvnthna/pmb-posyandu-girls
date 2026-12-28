import 'package:flutter/material.dart';
import '../../data/anak_store.dart';
import '../../theme.dart';
import '../../widgets/common.dart';
import 'meja1_demografi.dart';
import 'meja2_penimbangan.dart';
import 'meja3_pemeriksaan.dart';
import 'meja4_pengobatan.dart';
import 'meja5_edukasi.dart';

/// Beranda petugas: daftar 5 meja untuk pasien yang sedang dilayani.
class AlurScreen extends StatelessWidget {
  const AlurScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final meja = <_Meja>[
      _Meja(1, 'Data demografi', 'Kader · identitas anak dan ibu',
          (_) => const Meja1Demografi(), false),
      _Meja(2, 'Penimbangan', 'Kader · BB, TB, grafik, BGM',
          (_) => const Meja2Penimbangan(), false),
      _Meja(3, 'Pemeriksaan head to toe',
          'Inspeksi, palpasi, perkusi, auskultasi',
          (_) => const Meja3Pemeriksaan(), false),
      _Meja(4, 'Pengobatan', 'Nakes · penanganan',
          (_) => const Meja4Pengobatan(), true),
      _Meja(5, 'Edukasi dan penyuluhan', 'Nakes · imunisasi dan efeknya',
          (_) => const Meja5Edukasi(), true),
    ];

    return Scaffold(
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: EdgeInsets.fromLTRB(
                20, MediaQuery.of(context).padding.top + 8, 20, 24),
            decoration: const BoxDecoration(
              color: AppColors.ink,
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (Navigator.of(context).canPop())
                  TextButton.icon(
                    onPressed: () => Navigator.of(context).maybePop(),
                    icon: const Icon(Icons.arrow_back, size: 18),
                    label: const Text('Ganti peran'),
                    style: TextButton.styleFrom(
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.zero,
                        minimumSize: const Size(44, 44)),
                  ),
                const Text('Sabtu, 9 Januari 2027 · [Lokasi bulan ini]',
                    style: TextStyle(color: Colors.white, fontSize: 14)),
                const SizedBox(height: 4),
                const Text('Alur Posyandu',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.w800)),
                const SizedBox(height: 4),
                ListenableBuilder(
                  listenable: AnakStore.instance,
                  builder: (_, __) => Text(
                      'Pasien: ${AnakStore.instance.aktif?.ringkas ?? 'belum dipilih'}',
                      style:
                          const TextStyle(color: Colors.white, fontSize: 14)),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                for (final m in meja) ...[
                  _MejaTile(meja: m),
                  const Gap(12),
                ],
                const AppCard(
                  color: AppColors.amber,
                  radius: 14,
                  padding: EdgeInsets.all(14),
                  child: Text.rich(
                    TextSpan(children: [
                      TextSpan(text: 'Jika nakes tidak hadir, meja 4 dan 5 ditandai '),
                      TextSpan(
                          text: 'Belum diisi',
                          style: TextStyle(fontWeight: FontWeight.w800)),
                      TextSpan(text: ' agar tidak terlewat.'),
                    ]),
                    style: TextStyle(
                        fontSize: 13, height: 1.5, color: AppColors.amberText),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Meja {
  final int no;
  final String title, subtitle;
  final WidgetBuilder builder;
  final bool nakes;
  _Meja(this.no, this.title, this.subtitle, this.builder, this.nakes);
}

class _MejaTile extends StatelessWidget {
  final _Meja meja;
  const _MejaTile({required this.meja});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        // Buka meja dari daftar; tombol "Lanjut" di tiap meja menggantikan halaman.
        onTap: () => Navigator.of(context)
            .push(MaterialPageRoute(builder: meja.builder)),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: meja.nakes ? AppColors.salmon : AppColors.mint,
                  shape: BoxShape.circle,
                ),
                child: Text('${meja.no}',
                    style: const TextStyle(fontWeight: FontWeight.w800)),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(meja.title,
                        style: const TextStyle(
                            fontSize: 15, fontWeight: FontWeight.w800)),
                    Text(meja.subtitle,
                        style: const TextStyle(
                            fontSize: 13, color: AppColors.muted)),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: AppColors.muted),
            ],
          ),
        ),
      ),
    );
  }
}

/// Pindah ke meja berikutnya tanpa menumpuk halaman.
void goToMeja(BuildContext context, WidgetBuilder next) {
  Navigator.of(context).pushReplacement(MaterialPageRoute(builder: next));
}
