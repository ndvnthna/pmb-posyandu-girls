import 'package:flutter/material.dart';
// import '../../theme.dart';
import '../../widgets/common.dart';
import '../../widgets/kms_chart.dart';
import 'alur_screen.dart';
import 'meja3_pemeriksaan.dart';

class Kunjungan {
  Kunjungan(this.umur, this.bb, this.tb, this.lk, this.tanggal, this.gigiAda,
      this.gigiLubang, this.plakKotor, this.risiko);
  final int umur, gigiAda, gigiLubang;
  final double bb, tb, lk;
  final DateTime tanggal;
  final bool plakKotor;
  final String risiko;
}

const faktorRisiko = [
  'Minum susu botol saat tidur malam',
  'Mengemil makanan manis di antara waktu makan',
  'Tidak menyikat gigi sebelum tidur',
  'Mengemut makanan',
];

class Meja2Penimbangan extends StatefulWidget {
  const Meja2Penimbangan({super.key});

  @override
  State<Meja2Penimbangan> createState() => _Meja2PenimbanganState();
}

class _Meja2PenimbanganState extends State<Meja2Penimbangan> {
  final _nama = TextEditingController();
  final _umur = TextEditingController();
  final _bb = TextEditingController();
  final _tb = TextEditingController();
  final _lk = TextEditingController();
  final _ada = TextEditingController();
  final _lubang = TextEditingController();
  var _jk = JenisKelamin.perempuan;
  var _plakKotor = false;
  final _faktor = <String>{};
  // Sementara di memori: hilang saat aplikasi ditutup.
  static final _data = <String, List<Kunjungan>>{};
  static final _jkAnak = <String, JenisKelamin>{};
  static final _namaAnak = <String, String>{};
  String? _aktif;
  List<Kunjungan> get _riwayat => _data[_aktif] ?? [];

  void _kosongkan() {
    for (final c in [_umur, _bb, _tb, _lk, _ada, _lubang]) {
      c.clear();
    }
    _plakKotor = false;
    _faktor.clear();
  }

  void _anakBaru() => setState(() {
        _aktif = null;
        _nama.clear();
        _jk = JenisKelamin.perempuan;
        _kosongkan();
      });

  void _pilihAnak(String kunci) => setState(() {
        _aktif = kunci;
        _nama.text = _namaAnak[kunci]!;
        _jk = _jkAnak[kunci]!;
        _kosongkan();
      });

  @override
  void dispose() {
    for (final c in [_nama, _umur, _bb, _tb, _lk, _ada, _lubang]) {
      c.dispose();
    }
    super.dispose();
  }

  double? _angka(TextEditingController c) =>
      double.tryParse(c.text.trim().replaceAll(',', '.'));

  String get _risiko {
    if ((int.tryParse(_lubang.text) ?? 0) > 0) return 'Tinggi';
    return _faktor.isNotEmpty ? 'Sedang' : 'Rendah';
  }

  void _simpan() {
    final umur = int.tryParse(_umur.text.trim());
    final bb = _angka(_bb), tb = _angka(_tb), lk = _angka(_lk);
    final ada = int.tryParse(_ada.text.trim());
    final lubang = int.tryParse(_lubang.text.trim());
    String? salah;
    final nama = _nama.text.trim();
    if (nama.isEmpty) {
      salah = 'Isi nama anak.';
    } else if (umur == null || umur < 0 || umur > 60) {
      salah = 'Isi umur 0 sampai 60 bulan.';
    } else if (bb == null || bb < 1 || bb > 40) {
      salah = 'Periksa berat badan (kg).';
    } else if (tb == null || tb < 35 || tb > 130) {
      salah = 'Periksa panjang/tinggi badan (cm).';
    } else if (lk == null || lk < 25 || lk > 60) {
      salah = 'Periksa lingkar kepala (cm).';
    } else if (ada == null || lubang == null || lubang > ada || ada > 20) {
      salah = 'Periksa jumlah gigi (ada dan berlubang).';
    }
    if (salah != null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(salah)));
      return;
    }
    setState(() {
      final kunci = nama.toLowerCase();
      _aktif = kunci;
      _namaAnak[kunci] = nama;
      _jkAnak[kunci] = _jk;
      final daftar = _data.putIfAbsent(kunci, () => []);
      daftar.removeWhere((k) => k.umur == umur);
      daftar.add(Kunjungan(umur!, bb!, tb!, lk!, DateTime.now(), ada!,
          lubang!, _plakKotor, _risiko));
      daftar.sort((a, b) => a.umur.compareTo(b.umur));
    });
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('Data $nama tersimpan.')));
  }

  Widget _isian(String label, TextEditingController c) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: TextFieldLabeled(
            label: label,
            controller: c,
            keyboardType:
                const TextInputType.numberWithOptions(decimal: true)),
      );

  Widget _grafik(String judul, Ukuran u, double Function(Kunjungan) ambil) {
    final bbTb = u == Ukuran.bbTb;
    final tabel = standarBbTb[_jk]!;
    final xs = bbTb ? [for (final r in tabel) r[0]] : umurAcuan;
    final garis = bbTb
        ? (tabel.isEmpty
            ? <List<double>>[]
            : [
                for (var i = 1; i <= 4; i++) [for (final r in tabel) r[i]]
              ])
        : standar[_jk]![u]!;
    final akhir = _riwayat.isEmpty ? null : _riwayat.last;
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: AppCard(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(judul, style: const TextStyle(fontWeight: FontWeight.w700)),
            if (akhir != null && !bbTb)
              Text('Status: ${statusGizi(_jk, u, akhir.umur, ambil(akhir))}\n'
                  'Umur ${akhir.umur} bulan: ${ambil(akhir)}, '
                  '${posisiGaris(_jk, u, akhir.umur, ambil(akhir))}'),
            const Gap(8),
            KmsChart(
              xs: xs,
              garis: garis,
              titik: [
                for (final k in _riwayat)
                  Offset(bbTb ? k.tb : k.umur.toDouble(), ambil(k))
              ],
              latar: _jk == JenisKelamin.perempuan
                  ? Colors.pink.shade100
                  : Colors.blue.shade100,
              labelX: bbTb ? 'Panjang/tinggi (cm)' : 'Umur (bulan)',
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: 'Meja 2 · Penimbangan',
      subtitle: _namaAnak[_aktif] ?? 'Anak baru',
      backLabel: 'Alur 5 meja',
      bottom: PrimaryButton('Lanjut ke Meja 3',
          onPressed: () =>
              goToMeja(context, (_) => const Meja3Pemeriksaan())),
      children: [
        Wrap(
          spacing: 8,
          children: [
            for (final e in _namaAnak.entries)
              ChoiceChip(
                label: Text(e.value),
                selected: e.key == _aktif,
                onSelected: (_) => _pilihAnak(e.key),
              ),
          ],
        ),
        TextField(
          controller: _nama,
          textCapitalization: TextCapitalization.words,
          decoration: const InputDecoration(labelText: 'Nama anak'),
          // Nama diubah: grafik anak sebelumnya disembunyikan.
          onChanged: (_) => setState(() => _aktif = null),
        ),
        const Gap(10),
        SegmentedButton<JenisKelamin>(
          segments: const [
            ButtonSegment(
                value: JenisKelamin.perempuan, label: Text('Perempuan')),
            ButtonSegment(
                value: JenisKelamin.lakiLaki, label: Text('Laki-laki')),
          ],
          selected: {_jk},
          onSelectionChanged: (s) => setState(() => _jk = s.first),
        ),
        const Gap(14),
        _isian('Umur (bulan)', _umur),
        _isian('Berat badan (kg)', _bb),
        _isian('Panjang/tinggi badan (cm)', _tb),
        _isian('Lingkar kepala (cm)', _lk),
        const Text('Pemeriksaan gigi',
            style: TextStyle(fontWeight: FontWeight.w700)),
        const Gap(8),
        _isian('Jumlah gigi yang ada', _ada),
        _isian('Jumlah gigi berlubang', _lubang),
        SwitchListTile(
          title: Text(_plakKotor ? 'Plak: kotor' : 'Plak: bersih'),
          value: _plakKotor,
          onChanged: (v) => setState(() => _plakKotor = v),
        ),
        for (final f in faktorRisiko)
          CheckboxListTile(
            title: Text(f),
            value: _faktor.contains(f),
            onChanged: (v) =>
                setState(() => v! ? _faktor.add(f) : _faktor.remove(f)),
          ),
        const Gap(10),
        PrimaryButton('Simpan dan tampilkan grafik', onPressed: _simpan),
        const Gap(8),
        OutlinedButton(
            onPressed: _anakBaru, child: const Text('Input anak berikutnya')),
        const Gap(14),
        _grafik('Berat badan menurut umur', Ukuran.bbU, (k) => k.bb),
        _grafik('Panjang/tinggi badan menurut umur', Ukuran.tbU, (k) => k.tb),
        _grafik('Lingkar kepala menurut umur', Ukuran.lkU, (k) => k.lk),
        _grafik('Berat menurut panjang/tinggi badan', Ukuran.bbTb, (k) => k.bb),
        for (final k in _riwayat)
          ListTile(
            title: Text('Umur ${k.umur} bulan · risiko gigi ${k.risiko}'),
            subtitle: Text('${k.tanggal.day}/${k.tanggal.month}/'
                '${k.tanggal.year} · gigi ${k.gigiAda}, berlubang '
                '${k.gigiLubang}, plak ${k.plakKotor ? 'kotor' : 'bersih'}'),
            leading: CircleAvatar(
                backgroundColor: k.risiko == 'Tinggi'
                    ? Colors.red
                    : k.risiko == 'Sedang'
                        ? Colors.yellow
                        : Colors.green),
          ),
      ],
    );
  }
}