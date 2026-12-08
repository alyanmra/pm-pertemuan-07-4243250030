import 'package:flutter_test/flutter_test.dart';
import 'package:pm_pertemuan_07_4243250030/daftar_tugas_model.dart';

void tambahContoh(DaftarTugasModel m, String judul) {
  m.tambah(
    judul: judul,
    mataKuliah: 'Pemrograman Mobile',
    tenggat: DateTime(2026, 12, 20),
  );
}

void main() {
  test('tambah menambah tugas dan memberi notifikasi', () {
    final m = DaftarTugasModel();
    var notifikasi = 0;
    m.addListener(() => notifikasi++);

    tambahContoh(m, 'Tugas Rutin 7');

    expect(m.jumlahTotal, 1);
    expect(m.tugas.first.judul, 'Tugas Rutin 7');
    expect(m.tugas.first.selesai, false);
    expect(notifikasi, 1);
  });

  test('tandaiSelesai mengubah statistik', () {
    final m = DaftarTugasModel();
    tambahContoh(m, 'Tugas A');
    tambahContoh(m, 'Tugas B');

    m.tandaiSelesai(m.tugas.first.id);

    expect(m.jumlahTotal, 2);
    expect(m.jumlahSelesai, 1);
    expect(m.jumlahAktif, 1);
    expect(m.persentaseSelesai, 50);

    m.tandaiSelesai(m.tugas.first.id, selesai: false);
    expect(m.jumlahSelesai, 0);
  });

  test('hapus menghapus tugas, id tidak dikenal diabaikan', () {
    final m = DaftarTugasModel();
    tambahContoh(m, 'Tugas A');
    var notifikasi = 0;
    m.addListener(() => notifikasi++);

    m.hapus(999); // tidak ada
    expect(m.jumlahTotal, 1);
    expect(notifikasi, 0);

    m.hapus(m.tugas.first.id);
    expect(m.jumlahTotal, 0);
    expect(notifikasi, 1);
  });

  test('persentase 0 saat daftar kosong', () {
    final m = DaftarTugasModel();
    expect(m.persentaseSelesai, 0);
    expect(m.jumlahAktif, 0);
  });

  test('daftar tugas tidak bisa diubah dari luar model', () {
    final m = DaftarTugasModel();
    tambahContoh(m, 'Tugas A');
    expect(() => m.tugas.add(m.tugas.first), throwsUnsupportedError);
  });
}
