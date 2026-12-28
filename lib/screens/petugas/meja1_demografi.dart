import 'package:flutter/material.dart';
import '../../data/anak_store.dart';
import '../../theme.dart';
import '../../widgets/common.dart';
import 'alur_screen.dart';
import 'meja2_penimbangan.dart';

class Meja1Demografi extends StatefulWidget {
  const Meja1Demografi({super.key});

  @override
  State<Meja1Demografi> createState() => _Meja1DemografiState();
}

class _Meja1DemografiState extends State<Meja1Demografi> {
  final _store = AnakStore.instance;
  bool _anakBaru = false;

  final _cari = TextEditingController();
  final _nama = TextEditingController();
  final _nik = TextEditingController();
  final _ibu = TextEditingController();
  final _hp = TextEditingController();
  final _alamat = TextEditingController();
  final _berat = TextEditingController();
  final _tinggi = TextEditingController();
  final _lingkar = TextEditingController();
  final _anakKe = TextEditingController();
  DateTime? _lahir;
  String _gender = 'Perempuan';

  /// Kesalahan isian, kunci = nama field.
  Map<String, String> _salah = {};

  List<TextEditingController> get _semuaIsian => [
        _cari, _nama, _nik, _ibu, _hp, _alamat,
        _berat, _tinggi, _lingkar, _anakKe,
      ];

  /// Angka boleh ditulis dengan koma, contoh: 3,0.
  static double? _angka(TextEditingController c) =>
      double.tryParse(c.text.trim().replaceAll(',', '.'));

  /// Isian opsional: kosong boleh, selain itu harus angka lebih dari 0.
  static bool _angkaSalah(TextEditingController c) =>
      c.text.trim().isNotEmpty && !((_angka(c) ?? 0) > 0);

  static String _tampil(num? n, String satuan) => n == null
      ? ''
      : '${n.toString().replaceAll(RegExp(r'\.0$'), '').replaceAll('.', ',')} $satuan';

  @override
  void dispose() {
    for (final c in _semuaIsian) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final d = await showDatePicker(
      context: context,
      initialDate: _lahir ?? now,
      firstDate: DateTime(now.year - 7),
      lastDate: now,
    );
    if (d != null) setState(() => _lahir = d);
  }

  void _pesan(String teks) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(teks)));
  }

  void _simpan() {
    final nik = _nik.text.trim();
    final anakKeTeks = _anakKe.text.trim();
    final anakKe = int.tryParse(anakKeTeks);
    final salah = <String, String>{
      if (_nama.text.trim().isEmpty) 'nama': 'Isi nama anak',
      if (!RegExp(r'^\d{16}$').hasMatch(nik))
        'nik': 'NIK harus 16 digit angka'
      else if (_store.cariNik(nik) != null)
        'nik': 'NIK sudah terdaftar, gunakan pencarian',
      if (_lahir == null) 'lahir': 'Pilih tanggal lahir',
      if (_ibu.text.trim().isEmpty) 'ibu': 'Isi nama ibu / wali',
      if (_angkaSalah(_berat)) 'berat': 'Isi angka, contoh: 3,0',
      if (_angkaSalah(_tinggi)) 'tinggi': 'Isi angka, contoh: 49',
      if (_angkaSalah(_lingkar)) 'lingkar': 'Isi angka, contoh: 34',
      if (anakKeTeks.isNotEmpty && (anakKe == null || anakKe < 1))
        'anakKe': 'Isi angka bulat, contoh: 1',
    };
    setState(() => _salah = salah);
    if (salah.isNotEmpty) {
      _pesan('Periksa lagi isian yang ditandai merah');
      return;
    }

    final anak = Anak(
      nama: _nama.text.trim(),
      nik: nik,
      lahir: _lahir!,
      gender: _gender,
      namaIbu: _ibu.text.trim(),
      hp: _hp.text.trim(),
      alamat: _alamat.text.trim(),
      beratLahir: _angka(_berat),
      tinggiLahir: _angka(_tinggi),
      lingkarKepala: _angka(_lingkar),
      anakKe: anakKe,
    );
    _store.daftar(anak);
    _store.pilih(anak);

    FocusScope.of(context).unfocus();
    for (final c in _semuaIsian) {
      c.clear();
    }
    setState(() {
      _lahir = null;
      _gender = 'Perempuan';
      _anakBaru = false;
    });
    _pesan('Data ${anak.nama} tersimpan');
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _store,
      builder: (context, _) {
        final aktif = _store.aktif;

        Widget? bawah;
        if (_anakBaru) {
          bawah = PrimaryButton('Simpan data anak', onPressed: _simpan);
        } else if (aktif != null && _store.sudahHadir(aktif)) {
          bawah = PrimaryButton('Lanjut ke Meja 2',
              onPressed: () =>
                  goToMeja(context, (_) => const Meja2Penimbangan()));
        }

        return PageScaffold(
          title: 'Meja 1 · Data Demografi',
          backLabel: 'Alur 5 meja',
          bottom: bawah,
          children: [
            SegmentedButton<bool>(
              segments: const [
                ButtonSegment(value: false, label: Text('Sudah terdaftar')),
                ButtonSegment(value: true, label: Text('Tambah data')),
              ],
              selected: {_anakBaru},
              onSelectionChanged: (s) => setState(() => _anakBaru = s.first),
            ),
            const Gap(16),
            if (_anakBaru)
              ..._formBaru()
            else if (aktif != null)
              ..._detail(aktif)
            else
              ..._pencarian(),
          ],
        );
      },
    );
  }

  List<Widget> _pencarian() {
    final hasil = _store.cari(_cari.text);
    return [
      TextFieldLabeled(
        label: 'Cari anak',
        hint: 'Nama anak, nama ibu, atau NIK',
        controller: _cari,
        onChanged: (_) => setState(() {}),
      ),
      const Gap(12),
      for (final a in hasil) ...[
        Material(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          child: ListTile(
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14)),
            title: Text(a.ringkas,
                style: const TextStyle(fontWeight: FontWeight.w800)),
            subtitle: Text('Ibu ${a.namaIbu} · NIK ${a.nik}'),
            trailing: _store.sudahHadir(a)
                ? const StatusChip.ok('Sudah')
                : const Icon(Icons.chevron_right, color: AppColors.muted),
            onTap: () {
              FocusScope.of(context).unfocus();
              _store.pilih(a);
            },
          ),
        ),
        const Gap(8),
      ],
      if (hasil.isEmpty) ...[
        const Text('Data tidak ditemukan.',
            style: TextStyle(color: AppColors.muted)),
        const Gap(8),
        OutlinedButton(
          onPressed: () => setState(() => _anakBaru = true),
          child: const Text('Daftarkan anak baru'),
        ),
      ],
    ];
  }

  List<Widget> _detail(Anak a) {
    final hadir = _store.sudahHadir(a);
    final baris = <String, String>{
      'NIK': a.nik,
      'Tanggal lahir': formatTanggal(a.lahir),
      'Jenis kelamin': a.gender,
      'Nama ibu': a.namaIbu,
      'Nomor HP': a.hp,
      'Alamat': a.alamat,
      'Anak ke': a.anakKe?.toString() ?? '',
      'Berat lahir': _tampil(a.beratLahir, 'kg'),
      'Tinggi lahir': _tampil(a.tinggiLahir, 'cm'),
      'Lingkar kepala lahir': _tampil(a.lingkarKepala, 'cm'),
    };

    return [
      AppCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(a.ringkas,
                style:
                    const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
            const Gap(8),
            for (final e in baris.entries)
              Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Text('${e.key}: ${e.value.isEmpty ? '-' : e.value}',
                    style: const TextStyle(fontSize: 14)),
              ),
          ],
        ),
      ),
      const Gap(12),
      if (hadir) ...[
        AppCard(
          color: AppColors.mint,
          radius: 14,
          child: Row(
            children: [
              const Icon(Icons.check_circle, color: AppColors.primaryDark),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                    'Sudah posyandu hari ini (${formatTanggal(DateTime.now())})',
                    style: const TextStyle(
                        color: AppColors.primaryDark,
                        fontWeight: FontWeight.w700)),
              ),
            ],
          ),
        ),
        TextButton(
          onPressed: () => _store.batalkanHadir(a),
          child: const Text('Batalkan tanda hadir'),
        ),
      ] else
        PrimaryButton('Tandai sudah posyandu hari ini',
            onPressed: () => _store.tandaiHadir(a)),
      const Gap(8),
      TextButton(
        onPressed: () => _store.pilih(null),
        child: const Text('Cari anak lain'),
      ),
    ];
  }

  List<Widget> _formBaru() {
    return [
      TextFieldLabeled(
          label: 'Nama anak',
          hint: 'Nama lengkap',
          controller: _nama,
          errorText: _salah['nama']),
      const Gap(10),
      TextFieldLabeled(
          label: 'NIK anak',
          hint: '16 digit',
          keyboardType: TextInputType.number,
          controller: _nik,
          errorText: _salah['nik']),
      const Gap(10),
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: LabeledField(
              label: 'Tanggal lahir',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: OutlinedButton(
                      onPressed: _pickDate,
                      style: OutlinedButton.styleFrom(
                        alignment: Alignment.centerLeft,
                        backgroundColor: Colors.white,
                        foregroundColor:
                            Theme.of(context).colorScheme.onSurface,
                        side: const BorderSide(color: AppColors.border),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                      child: Text(
                          _lahir == null
                              ? 'Pilih tanggal'
                              : formatTanggal(_lahir!),
                          style: const TextStyle(fontWeight: FontWeight.w400)),
                    ),
                  ),
                  if (_salah['lahir'] != null)
                    Text(_salah['lahir']!,
                        style: TextStyle(
                            fontSize: 12,
                            color: Theme.of(context).colorScheme.error)),
                ],
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: LabeledField(
              label: 'Jenis kelamin',
              child: DropdownButtonFormField<String>(
                value: _gender,
                isExpanded: true,
                items: const [
                  DropdownMenuItem(
                      value: 'Perempuan', child: Text('Perempuan')),
                  DropdownMenuItem(
                      value: 'Laki-laki', child: Text('Laki-laki')),
                ],
                onChanged: (v) => setState(() => _gender = v ?? _gender),
              ),
            ),
          ),
        ],
      ),
      const Gap(10),
      TextFieldLabeled(
          label: 'Anak ke',
          hint: 'contoh: 1',
          keyboardType: TextInputType.number,
          controller: _anakKe,
          errorText: _salah['anakKe']),
      const Gap(10),
      TextFieldLabeled(
          label: 'Nama ibu',
          hint: 'Nama ibu / wali',
          controller: _ibu,
          errorText: _salah['ibu']),
      const Gap(10),
      TextFieldLabeled(
          label: 'Nomor HP (untuk pengingat)',
          hint: '08xx',
          keyboardType: TextInputType.phone,
          controller: _hp),
      const Gap(10),
      TextFieldLabeled(
          label: 'Alamat', hint: 'Dusun, RT/RW, desa', controller: _alamat),
      const Gap(10),
      TextFieldLabeled(
          label: 'Berat lahir (kg)',
          hint: 'contoh: 3,0',
          keyboardType:
              const TextInputType.numberWithOptions(decimal: true),
          controller: _berat,
          errorText: _salah['berat']),
      const Gap(10),
      TextFieldLabeled(
          label: 'Tinggi lahir (cm)',
          hint: 'contoh: 49',
          keyboardType:
              const TextInputType.numberWithOptions(decimal: true),
          controller: _tinggi,
          errorText: _salah['tinggi']),
      const Gap(10),
      TextFieldLabeled(
          label: 'Lingkar kepala lahir (cm)',
          hint: 'contoh: 34',
          keyboardType:
              const TextInputType.numberWithOptions(decimal: true),
          controller: _lingkar,
          errorText: _salah['lingkar']),
    ];
  }
}
