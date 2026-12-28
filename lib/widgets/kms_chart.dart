import 'package:flutter/material.dart';

enum JenisKelamin { perempuan, lakiLaki }

enum Ukuran { bbU, tbU, lkU, bbTb }

// Titik acuan (bulan). Di antaranya dihitung linear, jadi hanya perkiraan.
const umurAcuan = <double>[0, 6, 12, 24, 36, 48, 60];

// Urutan baris: -3 SD, -2 SD, 0 SD, +2 SD
const standar = <JenisKelamin, Map<Ukuran, List<List<double>>>>{
  JenisKelamin.lakiLaki: {
    Ukuran.bbU: [
      [2.1, 5.7, 6.9, 8.6, 10.0, 11.2, 12.4],
      [2.5, 6.4, 7.7, 9.7, 11.3, 12.7, 14.1],
      [3.3, 7.9, 9.6, 12.2, 14.3, 16.3, 18.3],
      [4.4, 9.8, 12.0, 15.3, 18.3, 21.2, 24.2],
    ],
    Ukuran.tbU: [
      [44.2, 61.2, 68.6, 78.0, 85.0, 90.7, 96.1],
      [46.1, 63.3, 71.0, 81.0, 88.7, 94.9, 100.7],
      [49.9, 67.6, 75.7, 87.1, 96.1, 103.3, 110.0],
      [53.7, 71.9, 80.5, 93.2, 103.5, 111.7, 119.2],
    ],
    Ukuran.lkU: [
      [30.7, 39.7, 42.2, 44.2, 45.2, 45.8, 46.3],
      [31.9, 40.9, 43.5, 45.5, 46.6, 47.3, 47.7],
      [34.5, 43.3, 46.1, 48.3, 49.5, 50.2, 50.7],
      [37.0, 45.8, 48.6, 51.0, 52.3, 53.1, 53.7],
    ],
  },
  JenisKelamin.perempuan: {
    Ukuran.bbU: [
      [2.0, 5.1, 6.3, 8.1, 9.6, 10.9, 12.1],
      [2.4, 5.7, 7.0, 9.0, 10.8, 12.3, 13.7],
      [3.2, 7.3, 8.9, 11.5, 13.9, 16.1, 18.2],
      [4.2, 9.3, 11.5, 14.8, 18.1, 21.5, 24.9],
    ],
    Ukuran.tbU: [
      [43.6, 59.0, 66.3, 76.0, 83.6, 89.8, 95.2],
      [45.4, 61.2, 68.9, 79.3, 87.4, 94.1, 99.9],
      [49.1, 65.7, 74.0, 85.7, 95.1, 102.7, 109.4],
      [52.9, 70.3, 79.2, 92.2, 102.7, 111.3, 118.9],
    ],
    Ukuran.lkU: [
      [30.3, 38.3, 40.9, 43.0, 44.3, 45.1, 45.7],
      [31.5, 39.6, 42.2, 44.4, 45.7, 46.5, 47.1],
      [33.9, 42.2, 44.9, 47.2, 48.5, 49.3, 49.9],
      [36.2, 44.8, 47.6, 49.9, 51.3, 52.2, 52.8],
    ],
  },
};

// BB menurut PB/TB: isi dari tabel resmi.
// Tiap baris: [panjang cm, -3, -2, 0, +2]
const standarBbTb = <JenisKelamin, List<List<double>>>{
  JenisKelamin.perempuan: [],
  JenisKelamin.lakiLaki: [],
};

double interpolasi(List<double> xs, List<double> ys, double x) {
  if (x <= xs.first) return ys.first;
  for (var i = 1; i < xs.length; i++) {
    if (x <= xs[i]) {
      final t = (x - xs[i - 1]) / (xs[i] - xs[i - 1]);
      return ys[i - 1] + (ys[i] - ys[i - 1]) * t;
    }
  }
  return ys.last;
}

String statusGizi(JenisKelamin jk, Ukuran u, int umur, double nilai) {
  final s = standar[jk]![u]!;
  double batas(int i) => interpolasi(umurAcuan, s[i], umur.toDouble());
  final sangatRendah = nilai < batas(0);
  final rendah = nilai < batas(1);
  final tinggi = nilai > batas(3);
  switch (u) {
    case Ukuran.bbU:
      if (sangatRendah) return 'Berat sangat kurang';
      if (rendah) return 'Berat kurang';
      return tinggi ? 'Risiko berat lebih' : 'Dalam -2 s.d. +2 SD';
    case Ukuran.tbU:
      if (sangatRendah) return 'Sangat pendek';
      if (rendah) return 'Pendek';
      return 'Normal';
    case Ukuran.lkU:
      if (rendah) return 'Di bawah -2 SD, rujuk';
      return tinggi ? 'Di atas +2 SD, rujuk' : 'Normal';
    case Ukuran.bbTb:
      return '';
  }
}

String posisiGaris(JenisKelamin jk, Ukuran u, int umur, double nilai) {
  const nama = ['-3 SD (hitam)', '-2 SD (merah)', '0 SD (hijau)', '+2 SD (merah)'];
  final b = [
    for (final g in standar[jk]![u]!)
      interpolasi(umurAcuan, g, umur.toDouble())
  ];
  if (nilai < b.first) return 'di bawah garis ${nama.first}';
  if (nilai > b.last) return 'di atas garis ${nama.last}';
  for (var i = 0; i < b.length; i++) {
    if ((nilai - b[i]).abs() < 0.05) return 'tepat di garis ${nama[i]}';
  }
  final i = b.indexWhere((x) => nilai < x);
  return 'di antara ${nama[i - 1]} dan ${nama[i]}';
}

class KmsChart extends StatelessWidget {
  const KmsChart({
    super.key,
    required this.xs,
    required this.garis,
    required this.titik,
    required this.latar,
    required this.labelX,
  });

  final List<double> xs;
  final List<List<double>> garis;
  final List<Offset> titik; // (x, hasil ukur)
  final Color latar;
  final String labelX;

  @override
  Widget build(BuildContext context) {
    if (xs.isEmpty) return const Text('Tabel standar belum diisi.');
    return Column(children: [
      Container(
        height: 220,
        width: double.infinity,
        color: latar,
        child: CustomPaint(painter: _KmsPainter(xs, garis, titik)),
      ),
      Text(labelX, style: const TextStyle(fontSize: 11)),
    ]);
  }
}

class _KmsPainter extends CustomPainter {
  _KmsPainter(this.xs, this.garis, this.titik);

  final List<double> xs;
  final List<List<double>> garis;
  final List<Offset> titik;

  @override
  void paint(Canvas canvas, Size size) {
    final semuaY = [
      ...garis.expand((g) => g),
      ...titik.map((t) => t.dy),
    ];
    final minY = semuaY.reduce((a, b) => a < b ? a : b) - 1;
    final maxY = semuaY.reduce((a, b) => a > b ? a : b) + 1;
    final area = Rect.fromLTRB(32, 8, size.width - 8, size.height - 20);
    canvas.drawRect(area, Paint()..color = Colors.white);

    Offset pos(double x, double y) => Offset(
          area.left + (x - xs.first) / (xs.last - xs.first) * area.width,
          area.bottom - (y - minY) / (maxY - minY) * area.height,
        );

    void tulis(String s, Offset o) {
      (TextPainter(
        text: TextSpan(
            text: s,
            style: const TextStyle(fontSize: 10, color: Colors.black)),
        textDirection: TextDirection.ltr,
      )..layout())
          .paint(canvas, o);
    }

    final kisi = Paint()..color = Colors.black12;
    for (var i = 0; i <= 4; i++) {
      final y = minY + (maxY - minY) * i / 4;
      final p = pos(xs.first, y);
      canvas.drawLine(p, Offset(area.right, p.dy), kisi);
      tulis(y.toStringAsFixed(0), Offset(6, p.dy - 6));
    }
    for (final x in xs) {
      final p = pos(x, minY);
      canvas.drawLine(p, Offset(p.dx, area.top), kisi);
      tulis(x.toStringAsFixed(0), Offset(p.dx - 6, area.bottom + 4));
    }

    const warna = [Colors.black, Colors.red, Colors.green, Colors.red];
    for (var i = 0; i < garis.length; i++) {
      final path = Path();
      for (var j = 0; j < xs.length; j++) {
        final p = pos(xs[j], garis[i][j]);
        j == 0 ? path.moveTo(p.dx, p.dy) : path.lineTo(p.dx, p.dy);
      }
      canvas.drawPath(
          path,
          Paint()
            ..color = warna[i]
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.5);
    }

    final biru = Paint()
      ..color = Colors.indigo
      ..strokeWidth = 2;
    for (var i = 0; i < titik.length; i++) {
      final p = pos(titik[i].dx.clamp(xs.first, xs.last), titik[i].dy);
      if (i > 0) {
        final q = titik[i - 1];
        canvas.drawLine(
            pos(q.dx.clamp(xs.first, xs.last), q.dy), p, biru);
      }
      // Titik pemeriksaan terakhir dibuat lebih besar.
      final terakhir = i == titik.length - 1;
      canvas.drawCircle(p, terakhir ? 7 : 4, biru);
      if (terakhir) {
        canvas.drawCircle(p, 3, Paint()..color = Colors.white);
        tulis(titik[i].dy.toStringAsFixed(1), p + const Offset(8, -16));
      }
    }
  }

  @override
  bool shouldRepaint(_KmsPainter old) => true;
}