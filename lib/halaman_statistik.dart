import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'daftar_tugas_model.dart';

class HalamanStatistik extends StatelessWidget {
  const HalamanStatistik({super.key});

  @override
  Widget build(BuildContext context) {
    final m = context.watch<DaftarTugasModel>();
    final persen = m.persentaseSelesai;
    final teks = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Statistik')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Progres tugas', style: teks.titleMedium),
                  const SizedBox(height: 12),
                  LinearProgressIndicator(value: persen / 100, minHeight: 10),
                  const SizedBox(height: 8),
                  Text('${persen.round()}% selesai'),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _KartuAngka(
                  label: 'Total',
                  nilai: m.jumlahTotal,
                  ikon: Icons.list_alt,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _KartuAngka(
                  label: 'Selesai',
                  nilai: m.jumlahSelesai,
                  ikon: Icons.check_circle_outline,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _KartuAngka(
                  label: 'Aktif',
                  nilai: m.jumlahAktif,
                  ikon: Icons.pending_actions,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _KartuAngka extends StatelessWidget {
  const _KartuAngka({
    required this.label,
    required this.nilai,
    required this.ikon,
  });

  final String label;
  final int nilai;
  final IconData ikon;

  @override
  Widget build(BuildContext context) {
    final teks = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Column(
          children: [
            Icon(ikon),
            const SizedBox(height: 8),
            Text('$nilai', style: teks.headlineMedium),
            Text(label, style: teks.bodyMedium),
          ],
        ),
      ),
    );
  }
}
