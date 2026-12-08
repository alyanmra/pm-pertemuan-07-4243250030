import 'package:flutter/foundation.dart';

import 'tugas_kuliah.dart';

class DaftarTugasModel extends ChangeNotifier {
  final List<TugasKuliah> _tugas = [];
  int _idBerikut = 1;

  List<TugasKuliah> get tugas => List.unmodifiable(_tugas);

  int get jumlahTotal => _tugas.length;
  int get jumlahSelesai => _tugas.where((t) => t.selesai).length;
  int get jumlahAktif => jumlahTotal - jumlahSelesai;
  double get persentaseSelesai =>
      jumlahTotal == 0 ? 0 : jumlahSelesai * 100 / jumlahTotal;

  void tambah({
    required String judul,
    required String mataKuliah,
    required DateTime tenggat,
  }) {
    _tugas.add(
      TugasKuliah(
        id: _idBerikut++,
        judul: judul,
        mataKuliah: mataKuliah,
        tenggat: tenggat,
      ),
    );
    notifyListeners();
  }

  void tandaiSelesai(int id, {bool selesai = true}) {
    final i = _tugas.indexWhere((t) => t.id == id);
    if (i == -1) return;
    _tugas[i] = _tugas[i].copyWith(selesai: selesai);
    notifyListeners();
  }

  void hapus(int id) {
    final jumlahAwal = _tugas.length;
    _tugas.removeWhere((t) => t.id == id);
    if (_tugas.length != jumlahAwal) notifyListeners();
  }
}
