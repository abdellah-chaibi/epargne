import 'package:flutter/material.dart';

class ProfilScreen extends StatelessWidget {
  const ProfilScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Mon profil'), centerTitle: true, backgroundColor: Colors.transparent),
        body: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
          child: Column(children: [
            const CircleAvatar(radius: 62, backgroundImage: NetworkImage('https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=400')),
            const SizedBox(height: 16),
            Text('Abdellah CHAIBI', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            Text('Application d’épargne personnelle', style: Theme.of(context).textTheme.bodyLarge),
            const SizedBox(height: 24),
            Card(elevation: 0, child: Padding(padding: const EdgeInsets.all(18), child: Column(children: const [
              _InfoRow(icon: Icons.badge_outlined, label: 'Matricule', value: '2026E16496'),
              Divider(height: 24),
              _InfoRow(icon: Icons.school_outlined, label: 'Filière', value: 'Licence Informatique Appliquée (Dev)'),
              Divider(height: 24),
              _InfoRow(icon: Icons.layers_outlined, label: 'Version du projet', value: 'V5'),
            ]))),
            const SizedBox(height: 16),
            Card(elevation: 0, color: Theme.of(context).colorScheme.primaryContainer.withValues(alpha: .55), child: const Padding(padding: EdgeInsets.all(18), child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Icon(Icons.lightbulb_outline),
              SizedBox(width: 12),
              Expanded(child: Text('Cette application permet de calculer simplement les intérêts d’une épargne et de consulter des opérations bancaires fictives.')),
            ]))),
          ]),
        ),
      );
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.icon, required this.label, required this.value});
  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Row(children: [
        Icon(icon, color: Theme.of(context).colorScheme.primary),
        const SizedBox(width: 14),
        Expanded(child: Text(label, style: const TextStyle(fontWeight: FontWeight.w600))),
        const SizedBox(width: 10),
        Flexible(child: Text(value, textAlign: TextAlign.end)),
      ]);
}
