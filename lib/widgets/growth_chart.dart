import 'package:flutter/material.dart';
import '../theme.dart';

/// Konfigurasi grafik KMS dalam sistem koordinat "viewBox" (seperti desain).
/// Zona: kuning (waspada), hijau (baik), merah (BGM).
///
/// CATATAN: zona di sini hanya ilustrasi. Untuk aplikasi asli, isi poligon zona
/// dari tabel standar WHO / KMS (Z-score) sesuai umur dan jenis kelamin.
class GrowthChartConfig {
  final double vbW, vbH;
  final Rect plot;
  final List<Offset> green; // poligon zona hijau
  final List<Offset> red; // poligon zona merah (BGM)
  final bool redLine; // garis batas BGM
  final List<Offset> points; // data anak
  final Map<int, String> xLabels; // x -> teks
  final Map<int, String> yLabels; // y -> teks

  const GrowthChartConfig({
    required this.vbW,
    required this.vbH,
    required this.plot,
    required this.green,
    required this.red,
    required this.points,
    this.redLine = true,
    this.xLabels = const {},
    this.yLabels = const {},
  });

  /// Berat badan menurut umur, tampilan orang tua (13-18 bulan).
  static const beratIbu = GrowthChartConfig(
    vbW: 320,
    vbH: 200,
    plot: Rect.fromLTRB(28, 10, 312, 170),
    green: [Offset(28, 90), Offset(312, 40), Offset(312, 105), Offset(28, 150)],
    red: [Offset(28, 162), Offset(312, 128), Offset(312, 170), Offset(28, 170)],
    points: [
      Offset(40, 117),
      Offset(92, 111),
      Offset(144, 108),
      Offset(196, 103),
      Offset(248, 97),
      Offset(300, 89),
    ],
    xLabels: {40: '13', 92: '14', 144: '15', 196: '16', 248: '17', 300: '18 bln'},
    yLabels: {45: '12', 100: '10', 155: '8'},
  );

  /// Berat badan menurut umur, meja penimbangan.
  static const beratMeja = GrowthChartConfig(
    vbW: 320,
    vbH: 130,
    plot: Rect.fromLTRB(0, 0, 320, 130),
    green: [Offset(0, 40), Offset(320, 10), Offset(320, 70), Offset(0, 100)],
    red: [Offset(0, 122), Offset(320, 96), Offset(320, 130), Offset(0, 130)],
    points: [Offset(40, 72), Offset(160, 62), Offset(280, 46)],
  );

  /// Tinggi badan menurut umur, meja penimbangan.
  static const tinggiMeja = GrowthChartConfig(
    vbW: 320,
    vbH: 110,
    plot: Rect.fromLTRB(0, 0, 320, 110),
    green: [Offset(0, 34), Offset(320, 8), Offset(320, 60), Offset(0, 84)],
    red: [Offset(0, 102), Offset(320, 80), Offset(320, 110), Offset(0, 110)],
    points: [Offset(40, 60), Offset(160, 50), Offset(280, 40)],
    redLine: false,
  );
}

class GrowthChart extends StatelessWidget {
  final GrowthChartConfig config;
  final String semanticsLabel;
  const GrowthChart(
      {super.key, required this.config, required this.semanticsLabel});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: semanticsLabel,
      image: true,
      child: AspectRatio(
        aspectRatio: config.vbW / config.vbH,
        child: CustomPaint(painter: _ChartPainter(config)),
      ),
    );
  }
}

class _ChartPainter extends CustomPainter {
  final GrowthChartConfig c;
  _ChartPainter(this.c);

  Path _poly(List<Offset> pts) {
    final p = Path()..moveTo(pts.first.dx, pts.first.dy);
    for (final o in pts.skip(1)) {
      p.lineTo(o.dx, o.dy);
    }
    return p..close();
  }

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / c.vbW, size.height / c.vbH);

    canvas.drawRect(c.plot, Paint()..color = AppColors.zoneYellow);
    canvas.drawPath(_poly(c.green), Paint()..color = AppColors.zoneGreen);
    canvas.drawPath(_poly(c.red), Paint()..color = AppColors.zoneRed);

    if (c.redLine) {
      canvas.drawLine(
        c.red.first,
        c.red[1],
        Paint()
          ..color = AppColors.bgmLine
          ..strokeWidth = 3
          ..style = PaintingStyle.stroke,
      );
    }

    final line = Path()..moveTo(c.points.first.dx, c.points.first.dy);
    for (final o in c.points.skip(1)) {
      line.lineTo(o.dx, o.dy);
    }
    canvas.drawPath(
      line,
      Paint()
        ..color = AppColors.ink
        ..strokeWidth = 3
        ..style = PaintingStyle.stroke
        ..strokeJoin = StrokeJoin.round,
    );
    final dot = Paint()..color = AppColors.ink;
    for (var i = 0; i < c.points.length; i++) {
      final last = i == c.points.length - 1;
      canvas.drawCircle(c.points[i], last ? 5 : 4, dot);
    }

    void label(String t, Offset at) {
      final tp = TextPainter(
        text: TextSpan(
            text: t,
            style: const TextStyle(fontSize: 11, color: AppColors.muted)),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, Offset(at.dx - tp.width / 2, at.dy - tp.height / 2));
    }

    c.xLabels.forEach((x, t) => label(t, Offset(x.toDouble(), c.vbH - 8)));
    c.yLabels.forEach((y, t) => label(t, Offset(12, y.toDouble())));

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _ChartPainter old) => old.c != c;
}
