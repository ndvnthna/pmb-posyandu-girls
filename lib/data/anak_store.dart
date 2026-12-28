import 'package:flutter/foundation.dart';

/// Data demografi satu anak.
class Anak {
  final String nama, nik, gender, namaIbu, hp, alamat;
  final DateTime lahir;
  final double? beratLahir, tinggiLahir, lingkarKepala;
  final int? anakKe;

  const Anak({
    required this.nama,
    required this.nik,
    required this.lahir,
    required this.gender,
    required this.namaIbu,
    this.hp = '',
    this.alamat = '',
    this.beratLahir,
    this.tinggiLahir,
    this.lingkarKepala,
    this.anakKe,
  });

  int umurBulan([DateTime? pada]) {
    final t = pada ?? DateTime.now();
    var bulan = (t.year - lahir.year) * 12 + t.month - lahir.month;
    if (t.day < lahir.day) bulan--;
    return bulan < 0 ? 0 : bulan;
  }

  String get ringkas => '$nama · ${umurBulan()} bulan';
}

String formatTanggal(DateTime d) => '${d.day.toString().padLeft(2, '0')}/'
    '${d.month.toString().padLeft(2, '0')}/${d.year}';

/// Penyimpanan sementara di memori: hilang saat aplikasi ditutup.
/// TODO: ganti dengan database (Firebase / REST API).
class AnakStore extends ChangeNotifier {
  AnakStore._();
  static final instance = AnakStore._();

  // Data contoh, hapus jika sudah memakai database.
  final List<Anak> _anak = [
    Anak(
      nama: 'Aisyah',
      nik: '3509000000000001',
      lahir: DateTime(2025, 6, 10),
      gender: 'Perempuan',
      namaIbu: 'Siti',
      alamat: 'Dusun contoh',
      beratLahir: 3.0,
      tinggiLahir: 49,
      lingkarKepala: 34,
      anakKe: 1,
    ),
  ];

  /// NIK -> tanggal-tanggal kehadiran di posyandu.
  final Map<String, Set<DateTime>> _hadir = {};

  Anak? _aktif;

  /// Anak yang sedang dilayani di meja 1 sampai 5.
  Anak? get aktif => _aktif;

  void pilih(Anak? anak) {
    _aktif = anak;
    notifyListeners();
  }

  Anak? cariNik(String nik) {
    for (final a in _anak) {
      if (a.nik == nik) return a;
    }
    return null;
  }

  /// Cari berdasarkan nama anak, nama ibu, atau NIK.
  List<Anak> cari(String kata) {
    final q = kata.trim().toLowerCase();
    return _anak
        .where((a) =>
            a.nama.toLowerCase().contains(q) ||
            a.namaIbu.toLowerCase().contains(q) ||
            a.nik.contains(q))
        .toList();
  }

  /// Mengembalikan false jika NIK sudah terdaftar.
  bool daftar(Anak anak) {
    if (cariNik(anak.nik) != null) return false;
    _anak.add(anak);
    notifyListeners();
    return true;
  }

  static DateTime _hari(DateTime? d) {
    final t = d ?? DateTime.now();
    return DateTime(t.year, t.month, t.day);
  }

  bool sudahHadir(Anak a, [DateTime? pada]) =>
      _hadir[a.nik]?.contains(_hari(pada)) ?? false;

  void tandaiHadir(Anak a, [DateTime? pada]) {
    _hadir.putIfAbsent(a.nik, () => {}).add(_hari(pada));
    notifyListeners();
  }

  void batalkanHadir(Anak a, [DateTime? pada]) {
    _hadir[a.nik]?.remove(_hari(pada));
    notifyListeners();
  }
}
