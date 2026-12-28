import 'package:flutter_test/flutter_test.dart';
import 'package:posyandu_app/data/anak_store.dart';

void main() {
  final store = AnakStore.instance;

  test('cari anak terdaftar dan tolak NIK ganda', () {
    final a = store.cari('siti').single;
    expect(a.nama, 'Aisyah');
    expect(store.daftar(a), isFalse);
    expect(store.cari('tidak ada'), isEmpty);
  });

  test('tanda hadir hanya berlaku pada hari itu', () {
    final a = store.cari('aisyah').single;
    store.tandaiHadir(a, DateTime(2027, 1, 9, 8));
    expect(store.sudahHadir(a, DateTime(2027, 1, 9, 17)), isTrue);
    expect(store.sudahHadir(a, DateTime(2027, 2, 9)), isFalse);
  });
}
