import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'daftar_tugas_model.dart';
import 'tugas_kuliah.dart';

enum FilterTugas {
  semua('Semua'),
  aktif('Aktif'),
  selesai('Selesai');

  const FilterTugas(this.label);
  final String label;
}

class HalamanDaftar extends StatefulWidget {
  const HalamanDaftar({super.key});

  @override
  State<HalamanDaftar> createState() => _HalamanDaftarState();
}

class _HalamanDaftarState extends State<HalamanDaftar> {
  FilterTugas _filter = FilterTugas.semua;

  bool _lolos(TugasKuliah t) => switch (_filter) {
    FilterTugas.semua => true,
    FilterTugas.aktif => !t.selesai,
    FilterTugas.selesai => t.selesai,
  };

  @override
  Widget build(BuildContext context) {
    final model = context.watch<DaftarTugasModel>();
    final tampil = model.tugas.where(_lolos).toList()
      ..sort((a, b) => a.tenggat.compareTo(b.tenggat));

    final sekarang = DateTime.now();
    final hariIni = DateTime(sekarang.year, sekarang.month, sekarang.day);
    final skema = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Planner Tugas')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/tambah'),
        icon: const Icon(Icons.add),
        label: const Text('Tambah'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: Wrap(
              spacing: 8,
              children: [
                for (final f in FilterTugas.values)
                  FilterChip(
                    label: Text(f.label),
                    selected: _filter == f,
                    onSelected: (_) => setState(() => _filter = f),
                  ),
              ],
            ),
          ),
          Expanded(
            child: tampil.isEmpty
                ? Center(
                    child: Text(
                      model.tugas.isEmpty
                          ? 'Belum ada tugas. Ketuk Tambah untuk mulai.'
                          : 'Tidak ada tugas pada filter ini.',
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.only(bottom: 88),
                    itemCount: tampil.length,
                    itemBuilder: (context, i) {
                      final t = tampil[i];
                      final terlambat =
                          !t.selesai && t.tenggat.isBefore(hariIni);
                      return ListTile(
                        leading: Checkbox(
                          value: t.selesai,
                          onChanged: (v) => context
                              .read<DaftarTugasModel>()
                              .tandaiSelesai(t.id, selesai: v ?? false),
                        ),
                        title: Text(
                          t.judul,
                          style: t.selesai
                              ? const TextStyle(
                                  decoration: TextDecoration.lineThrough,
                                )
                              : null,
                        ),
                        subtitle: Text(
                          '${t.mataKuliah} · Tenggat ${t.tenggat.tanggalIndonesia}',
                          style: terlambat
                              ? TextStyle(color: skema.error)
                              : null,
                        ),
                        trailing: IconButton(
                          tooltip: 'Hapus',
                          icon: const Icon(Icons.delete_outline),
                          onPressed: () =>
                              context.read<DaftarTugasModel>().hapus(t.id),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
