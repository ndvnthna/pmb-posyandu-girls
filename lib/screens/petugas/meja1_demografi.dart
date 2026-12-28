import 'package:flutter/material.dart';
import '../../widgets/common.dart';
import 'alur_screen.dart';
import 'meja2_penimbangan.dart';

class Meja1Demografi extends StatefulWidget {
  const Meja1Demografi({super.key});

  @override
  State<Meja1Demografi> createState() => _Meja1DemografiState();
}

class _Meja1DemografiState extends State<Meja1Demografi> {
  DateTime? _lahir;
  String _gender = 'Perempuan';

  String get _lahirText => _lahir == null
      ? 'Pilih tanggal'
      : '${_lahir!.day.toString().padLeft(2, '0')}/'
          '${_lahir!.month.toString().padLeft(2, '0')}/${_lahir!.year}';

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

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: 'Meja 1 · Data Demografi',
      backLabel: 'Alur 5 meja',
      bottom: PrimaryButton('Lanjut ke Meja 2',
          onPressed: () =>
              goToMeja(context, (_) => const Meja2Penimbangan())),
      children: [
        const TextFieldLabeled(label: 'Nama anak', hint: 'Nama lengkap'),
        const Gap(10),
        const TextFieldLabeled(
            label: 'NIK anak',
            hint: '16 digit',
            keyboardType: TextInputType.number),
        const Gap(10),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: LabeledField(
                label: 'Tanggal lahir',
                child: SizedBox(
                  height: 48,
                  child: OutlinedButton(
                    onPressed: _pickDate,
                    style: OutlinedButton.styleFrom(
                      alignment: Alignment.centerLeft,
                      backgroundColor: Colors.white,
                      foregroundColor: Theme.of(context).colorScheme.onSurface,
                      side: const BorderSide(color: Color(0xFFB9C8C4)),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                    child: Text(_lahirText,
                        style: const TextStyle(fontWeight: FontWeight.w400)),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: LabeledField(
                label: 'Jenis kelamin',
                child: DropdownButtonFormField<String>(
                  value: _gender,
                  items: const [
                    DropdownMenuItem(value: 'Perempuan', child: Text('Perempuan')),
                    DropdownMenuItem(value: 'Laki-laki', child: Text('Laki-laki')),
                  ],
                  onChanged: (v) => setState(() => _gender = v ?? _gender),
                ),
              ),
            ),
          ],
        ),
        const Gap(10),
        const TextFieldLabeled(label: 'Nama ibu', hint: 'Nama ibu / wali'),
        const Gap(10),
        const TextFieldLabeled(
            label: 'Nomor HP (untuk pengingat)',
            hint: '08xx',
            keyboardType: TextInputType.phone),
        const Gap(10),
        const TextFieldLabeled(label: 'Alamat', hint: 'Dusun, RT/RW, desa'),
        const Gap(10),
        const TextFieldLabeled(
            label: 'Berat lahir (kg)',
            hint: 'contoh: 3,0',
            keyboardType: TextInputType.numberWithOptions(decimal: true)),
      ],
    );
  }
}
