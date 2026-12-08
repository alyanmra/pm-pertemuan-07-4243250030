class TugasKuliah {
  const TugasKuliah({
    required this.id,
    required this.judul,
    required this.mataKuliah,
    required this.tenggat,
    this.selesai = false,
  });

  final int id;
  final String judul;
  final String mataKuliah;
  final DateTime tenggat;
  final bool selesai;

  TugasKuliah copyWith({bool? selesai}) => TugasKuliah(
    id: id,
    judul: judul,
    mataKuliah: mataKuliah,
    tenggat: tenggat,
    selesai: selesai ?? this.selesai,
  );
}

extension FormatTanggal on DateTime {
  String get tanggalIndonesia {
    const bulan = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'Mei',
      'Jun',
      'Jul',
      'Agu',
      'Sep',
      'Okt',
      'Nov',
      'Des',
    ];
    return '$day ${bulan[month - 1]} $year';
  }
}
