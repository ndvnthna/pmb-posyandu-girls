import 'package:flutter/material.dart';
import '../theme.dart';

/// Kartu putih membulat.
class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;
  final Color color;
  final double radius;
  final bool shadow;
  const AppCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.color = Colors.white,
    this.radius = 16,
    this.shadow = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(radius),
        boxShadow: shadow
            ? const [
                BoxShadow(
                    color: Color(0x1414302B), blurRadius: 16, offset: Offset(0, 4))
              ]
            : null,
      ),
      child: child,
    );
  }
}

/// Chip status kecil (Sudah, Waktunya, Gizi baik, ...).
class StatusChip extends StatelessWidget {
  final String label;
  final Color bg;
  final Color fg;
  const StatusChip(this.label, {super.key, required this.bg, required this.fg});

  const StatusChip.ok(this.label, {super.key})
      : bg = AppColors.mint,
        fg = AppColors.primaryDark;
  const StatusChip.warn(this.label, {super.key})
      : bg = AppColors.amber,
        fg = AppColors.amberText;
  const StatusChip.alert(this.label, {super.key})
      : bg = AppColors.salmon,
        fg = AppColors.salmonText;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration:
          BoxDecoration(color: bg, borderRadius: BorderRadius.circular(99)),
      child: Text(label,
          style: TextStyle(color: fg, fontSize: 12, fontWeight: FontWeight.w700)),
    );
  }
}

/// Tombol utama lebar penuh, tinggi 52.
class PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  const PrimaryButton(this.label, {super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: FilledButton(
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
        ),
        child: Text(label),
      ),
    );
  }
}

/// Field berlabel (label di atas, tebal kecil).
class LabeledField extends StatelessWidget {
  final String label;
  final Widget child;
  const LabeledField({super.key, required this.label, required this.child});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
        const SizedBox(height: 4),
        child,
      ],
    );
  }
}

/// Field teks sederhana dengan label.
class TextFieldLabeled extends StatelessWidget {
  final String label;
  final String? hint;
  final TextInputType? keyboardType;
  final TextEditingController? controller;
  final int maxLines;
  final String? errorText;
  final ValueChanged<String>? onChanged;
  const TextFieldLabeled({
    super.key,
    required this.label,
    this.hint,
    this.keyboardType,
    this.controller,
    this.maxLines = 1,
    this.errorText,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return LabeledField(
      label: label,
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        maxLines: maxLines,
        onChanged: onChanged,
        decoration: InputDecoration(hintText: hint, errorText: errorText),
      ),
    );
  }
}

/// Header halaman dalam: tombol kembali + judul + subjudul opsional.
class PageHeader extends StatelessWidget {
  final String title;
  final String? subtitle;
  final String backLabel;
  const PageHeader(
      {super.key, required this.title, this.subtitle, this.backLabel = 'Kembali'});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (Navigator.of(context).canPop())
            TextButton.icon(
              onPressed: () => Navigator.of(context).maybePop(),
              icon: const Icon(Icons.arrow_back, size: 18),
              label: Text(backLabel),
              style: TextButton.styleFrom(
                foregroundColor: AppColors.primary,
                minimumSize: const Size(44, 44),
                padding: EdgeInsets.zero,
                textStyle:
                    const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
              ),
            ),
          Text(title,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
          if (subtitle != null) ...[
            const SizedBox(height: 2),
            Text(subtitle!,
                style: const TextStyle(fontSize: 14, color: AppColors.muted)),
          ],
        ],
      ),
    );
  }
}

/// Kerangka halaman: SafeArea + header + isi bisa di-scroll + tombol bawah tetap.
class PageScaffold extends StatelessWidget {
  final String title;
  final String? subtitle;
  final String backLabel;
  final List<Widget> children;
  final Widget? bottom;
  final bool showHeader;
  const PageScaffold({
    super.key,
    required this.title,
    this.subtitle,
    this.backLabel = 'Kembali',
    required this.children,
    this.bottom,
    this.showHeader = true,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            if (showHeader)
              Align(
                alignment: Alignment.centerLeft,
                child: PageHeader(
                    title: title, subtitle: subtitle, backLabel: backLabel),
              ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
                children: children,
              ),
            ),
            if (bottom != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
                child: bottom,
              ),
          ],
        ),
      ),
    );
  }
}

/// Jarak vertikal.
class Gap extends StatelessWidget {
  final double h;
  const Gap(this.h, {super.key});
  @override
  Widget build(BuildContext context) => SizedBox(height: h);
}
