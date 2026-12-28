# Posyandu App (Flutter)

Terjemahan dari desain referensi "Referensi Posyandu Mobile" (10 layar).

## Menjalankan

Folder ini hanya berisi `lib/` dan `pubspec.yaml`. Buat kerangka platform dulu:

```
flutter create posyandu_app
# salin lib/ dan pubspec.yaml dari folder ini ke proyek baru (timpa)
cd posyandu_app
flutter pub get
flutter run
```

## Struktur

- `lib/main.dart`: aplikasi + layar pilih peran (sementara, ganti dengan login)
- `lib/theme.dart`: warna dan tema (font Plus Jakarta Sans via `google_fonts`)
- `lib/widgets/`: komponen bersama dan grafik KMS (`CustomPainter`)
- `lib/screens/ibu/`: Beranda, Grafik, Jadwal (tab bawah), Vaksin
- `lib/screens/petugas/`: Alur 5 meja dan meja 1 sampai 5

## Yang masih contoh (perlu dikerjakan)

- Semua data (Aisyah, jadwal, riwayat) masih tulisan tetap.
- Grafik dan status BGM masih ilustrasi. Perlu tabel standar WHO/KMS.
- Form belum menyimpan. Perlu backend/database (misalnya Firebase atau REST API) dan login.
- Pengingat imunisasi masih simulasi. Pakai `flutter_local_notifications` atau Firebase Cloud Messaging.
- Meja 4 dan 5 belum punya tanda "Belum diisi" otomatis kalau nakes tidak hadir.
- Jadwal imunisasi di layar Jadwal dan Vaksin: cocokkan dengan jadwal resmi Kemenkes/IDAI.
