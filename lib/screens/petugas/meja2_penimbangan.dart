import 'package:flutter/material.dart';
import '../../data/anak_store.dart';
import '../../theme.dart';
import '../../widgets/common.dart';
import '../../widgets/growth_chart.dart';
import 'alur_screen.dart';
import 'meja3_pemeriksaan.dart';

class Meja2Penimbangan extends StatefulWidget {
  const Meja2Penimbangan({super.key});

  @override
  State<Meja2Penimbangan> createState() => _Meja2PenimbanganState();
}

class _Meja2PenimbanganState extends State<Meja2Penimbangan> {
  final _bb = TextEditingController(text: '10,4');
  final _tb = TextEditingController(text: '80');

  @override
  void dispose() {
    _bb.dispose();
    _tb.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const decimal = TextInputType.numberWithOptions(decimal: true);
    return PageScaffold(
      title: 'Meja 2 · Penimbangan',
      subtitle: AnakStore.instance.aktif?.ringkas ?? 'Belum ada anak dipilih',
      backLabel: 'Alur 5 meja',
      bottom: PrimaryButton('Lanjut ke Meja 3',
          onPressed: () =>
              goToMeja(context, (_) => const Meja3Pemeriksaan())),
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: TextFieldLabeled(
                  label: 'Berat badan (kg)', controller: _bb, keyboardType: decimal),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: TextFieldLabeled(
                  label: 'Tinggi badan (cm)', controller: _tb, keyboardType: decimal),
            ),
          ],
        ),
        const Gap(14),
        const AppCard(
          padding: EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Berat badan menurut umur (kg)',
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
              Gap(8),
              GrowthChart(
                config: GrowthChartConfig.beratMeja,
                semanticsLabel:
                    'Ilustrasi grafik berat badan 16 sampai 18 bulan naik di zona hijau, di atas garis merah',
              ),
            ],
          ),
        ),
        const Gap(14),
        const AppCard(
          padding: EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Tinggi badan menurut umur (cm)',
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
              Gap(8),
              GrowthChart(
                config: GrowthChartConfig.tinggiMeja,
                semanticsLabel:
                    'Ilustrasi grafik tinggi badan 16 sampai 18 bulan naik di zona hijau',
              ),
            ],
          ),
        ),
        const Gap(14),
        // TODO: hitung dari BB/TB + umur + jenis kelamin memakai tabel WHO/KMS.
        const AppCard(
          color: AppColors.mint,
          radius: 12,
          padding: EdgeInsets.all(12),
          child: Text.rich(
            TextSpan(children: [
              TextSpan(text: 'Status: '),
              TextSpan(
                  text: 'Naik', style: TextStyle(fontWeight: FontWeight.w800)),
              TextSpan(text: ' · Tidak BGM (di atas garis merah)'),
            ]),
            style: TextStyle(fontSize: 14, color: AppColors.primaryDark),
          ),
        ),
      ],
    );
  }
}
