import 'package:archbase_flutter/archbase_flutter.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const ArchbaseAppBar(
        title: 'Dashboard',
        subtitle: 'Visão geral',
        showBackButton: false,
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
        children: [
          _kpiRow(),
          const SizedBox(height: 16),
          _vendasChart(),
          const SizedBox(height: 16),
          _statusChart(),
          const SizedBox(height: 16),
          _recentList(),
        ],
      ),
    );
  }

  // -------------------------------------------------------------------------
  // KPIs
  // -------------------------------------------------------------------------

  Widget _kpiRow() {
    return Row(
      children: const [
        Expanded(child: _KpiCard(label: 'Itens', value: '128', icon: LucideIcons.box, color: Colors.blue)),
        SizedBox(width: 12),
        Expanded(child: _KpiCard(label: 'Ativos', value: '92', icon: LucideIcons.circleCheck, color: Colors.green)),
        SizedBox(width: 12),
        Expanded(child: _KpiCard(label: 'Pendentes', value: '36', icon: LucideIcons.clock, color: Colors.orange)),
      ],
    );
  }

  // -------------------------------------------------------------------------
  // Charts (dados fake — substitua pelo seu controller real)
  // -------------------------------------------------------------------------

  Widget _vendasChart() {
    return ArchbaseCard(
      title: 'Vendas — últimos 7 dias',
      body: ArchbaseLineChart(
        height: 220,
        showLegend: false,
        series: [
          ArchbaseChartSeries(
            name: 'Vendas',
            points: const [
              ArchbaseChartPoint(0, 12),
              ArchbaseChartPoint(1, 18),
              ArchbaseChartPoint(2, 15),
              ArchbaseChartPoint(3, 22),
              ArchbaseChartPoint(4, 28),
              ArchbaseChartPoint(5, 24),
              ArchbaseChartPoint(6, 31),
            ],
          ),
        ],
        xLabelFormatter: (v) {
          const labels = ['S', 'T', 'Q', 'Q', 'S', 'S', 'D'];
          final i = v.toInt();
          return (i >= 0 && i < labels.length) ? labels[i] : '';
        },
      ),
    );
  }

  Widget _statusChart() {
    return ArchbaseCard(
      title: 'Por status',
      body: ArchbasePieChart(
        size: 220,
        donut: true,
        centerText: '128',
        centerSubtext: 'total',
        slices: const [
          ArchbaseChartSlice(label: 'Ativos', value: 92),
          ArchbaseChartSlice(label: 'Pendentes', value: 36),
        ],
      ),
    );
  }

  // -------------------------------------------------------------------------
  // Lista recente
  // -------------------------------------------------------------------------

  Widget _recentList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        ArchbaseSectionHeader(title: 'Atividade recente'),
        ArchbaseCard(
          title: 'Item ABC criado',
          subtitle: 'há 5 min',
          leading: Icon(LucideIcons.plus),
        ),
        ArchbaseCard(
          title: 'Item XYZ atualizado',
          subtitle: 'há 22 min',
          leading: Icon(LucideIcons.squarePen),
        ),
        ArchbaseCard(
          title: 'Item 123 excluído',
          subtitle: 'há 1 h',
          leading: Icon(LucideIcons.trash2),
        ),
      ],
    );
  }
}

class _KpiCard extends StatelessWidget {
  const _KpiCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return ArchbaseCard(
      margin: EdgeInsets.zero,
      padding: const EdgeInsets.all(12),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(height: 8),
          Text(value, style: Theme.of(context).textTheme.headlineSmall),
          Text(label, style: Theme.of(context).textTheme.bodySmall),
        ],
      ),
    );
  }
}
