import 'package:flutter/material.dart';

import '../models/operation.dart';

class ListeScreen extends StatelessWidget {
  const ListeScreen({super.key});

  static const _operations = [
    Operation(libelle: 'Salaire mensuel', date: '01 décembre 2026', type: 'Dépôt', montant: 8500, imageUrl: 'https://images.unsplash.com/photo-1554224155-6726b3ff858f?w=200'),
    Operation(libelle: 'Courses alimentaires', date: '03 décembre 2026', type: 'Retrait', montant: 620.50, imageUrl: 'https://images.unsplash.com/photo-1542838132-92c53300491e?w=200'),
    Operation(libelle: 'Virement épargne', date: '05 décembre 2026', type: 'Dépôt', montant: 2000, imageUrl: 'https://images.unsplash.com/photo-1579621970563-ebec7560ff3e?w=200'),
    Operation(libelle: 'Facture internet', date: '07 décembre 2026', type: 'Retrait', montant: 299, imageUrl: 'https://images.unsplash.com/photo-1556742049-0cfed4f6a45d?w=200'),
    Operation(libelle: 'Remboursement', date: '12 décembre 2026', type: 'Dépôt', montant: 750, imageUrl: 'https://images.unsplash.com/photo-1556740749-887f6717d7e4?w=200'),
    Operation(libelle: 'Transport', date: '15 décembre 2026', type: 'Retrait', montant: 180, imageUrl: 'https://images.unsplash.com/photo-1544620347-c4fd4a3d5957?w=200'),
    Operation(libelle: 'Prime exceptionnelle', date: '20 décembre 2026', type: 'Dépôt', montant: 1200, imageUrl: 'https://images.unsplash.com/photo-1526304640581-d334cdbbf45e?w=200'),
    Operation(libelle: 'Loisirs', date: '24 décembre 2026', type: 'Retrait', montant: 450, imageUrl: 'https://images.unsplash.com/photo-1514525253161-7a46d19cd819?w=200'),
  ];

  String _format(double value) => '${value.toStringAsFixed(2)} DH';

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Opérations'), centerTitle: true, backgroundColor: Colors.transparent),
        body: ListView.builder(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          itemCount: _operations.length,
          itemBuilder: (context, index) {
            final operation = _operations[index];
            final color = operation.estDepot ? Colors.green.shade700 : Colors.red.shade700;
            return Card(
              elevation: 0,
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                leading: ClipRRect(borderRadius: BorderRadius.circular(10), child: Image.network(operation.imageUrl, width: 52, height: 52, fit: BoxFit.cover, errorBuilder: (_, __, ___) => Container(width: 52, height: 52, color: Colors.grey.shade200, child: const Icon(Icons.image_not_supported_outlined)))),
                title: Text(operation.libelle, style: const TextStyle(fontWeight: FontWeight.w600)),
                subtitle: Text('${operation.date}\n${operation.type}'),
                isThreeLine: true,
                trailing: Text('${operation.estDepot ? '+' : '−'} ${_format(operation.montant)}', style: TextStyle(color: color, fontWeight: FontWeight.bold)),
                onTap: () => _showDetails(context, operation),
              ),
            );
          },
        ),
      );

  void _showDetails(BuildContext context, Operation operation) {
    final color = operation.estDepot ? Colors.green.shade700 : Colors.red.shade700;
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(operation.libelle),
        content: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Date : ${operation.date}'), const SizedBox(height: 8), Text('Type : ${operation.type}'), const SizedBox(height: 8), Text('Montant : ${operation.estDepot ? '+' : '−'} ${_format(operation.montant)}', style: TextStyle(color: color, fontWeight: FontWeight.bold))]),
        actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Fermer'))],
      ),
    );
  }
}
