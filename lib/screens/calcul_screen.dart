import 'package:flutter/material.dart';

class CalculScreen extends StatefulWidget {
  const CalculScreen({super.key});

  @override
  State<CalculScreen> createState() => _CalculScreenState();
}

class _CalculScreenState extends State<CalculScreen> {
  final _capitalController = TextEditingController();
  final _tauxController = TextEditingController();
  final _dureeController = TextEditingController();
  String? _errorMessage;
  double? _interets;
  double? _montantFinal;

  @override
  void dispose() {
    _capitalController.dispose();
    _tauxController.dispose();
    _dureeController.dispose();
    super.dispose();
  }

  void _calculer() {
    final capital = double.tryParse(_capitalController.text.trim().replaceAll(',', '.'));
    final taux = double.tryParse(_tauxController.text.trim().replaceAll(',', '.'));
    final duree = int.tryParse(_dureeController.text.trim());
    setState(() {
      _errorMessage = null;
      _interets = null;
      _montantFinal = null;
      if (capital == null || taux == null || duree == null) {
        _errorMessage = 'Veuillez remplir tous les champs avec des nombres valides.';
      } else if (capital <= 0) {
        _errorMessage = 'Le capital doit être supérieur à 0 DH.';
      } else if (taux < 0 || taux > 100) {
        _errorMessage = 'Le taux doit être compris entre 0 et 100 %.';
      } else if (duree <= 0) {
        _errorMessage = 'La durée doit être supérieure à 0 mois.';
      } else {
        _interets = capital * taux / 100 * duree / 12;
        _montantFinal = capital + _interets!;
      }
    });
  }

  void _effacer() {
    _capitalController.clear();
    _tauxController.clear();
    _dureeController.clear();
    setState(() { _errorMessage = null; _interets = null; _montantFinal = null; });
  }

  String _format(double value) => '${value.toStringAsFixed(2)} DH';

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Calcul d’épargne'), centerTitle: true, backgroundColor: Colors.transparent),
        body: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Text('Calculez votre rendement', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            Text('Saisissez les informations de votre épargne.', style: Theme.of(context).textTheme.bodyLarge),
            const SizedBox(height: 24),
            _numberField(_capitalController, 'Capital initial', 'Ex. 10000', Icons.account_balance_wallet_outlined, decimal: true),
            const SizedBox(height: 14),
            _numberField(_tauxController, 'Taux annuel (%)', 'Ex. 3', Icons.percent, decimal: true),
            const SizedBox(height: 14),
            _numberField(_dureeController, 'Durée (mois)', 'Ex. 18', Icons.calendar_month_outlined),
            const SizedBox(height: 22),
            Row(children: [
              Expanded(child: FilledButton.icon(onPressed: _calculer, icon: const Icon(Icons.calculate), label: const Text('Calculer'), style: FilledButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 15)))),
              const SizedBox(width: 12),
              OutlinedButton.icon(onPressed: _effacer, icon: const Icon(Icons.clear), label: const Text('Effacer'), style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 15))),
            ]),
            if (_errorMessage != null) ...[
              const SizedBox(height: 18),
              _message(Icons.error_outline, _errorMessage!, Theme.of(context).colorScheme.errorContainer, Theme.of(context).colorScheme.onErrorContainer),
            ],
            if (_montantFinal != null) ...[
              const SizedBox(height: 18),
              Card(elevation: 0, color: Theme.of(context).colorScheme.primaryContainer, child: Padding(padding: const EdgeInsets.all(20), child: Column(children: [
                const Text('Résultat', style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                _resultRow('Intérêts simples', _format(_interets!)),
                const Divider(height: 24),
                _resultRow('Montant final', _format(_montantFinal!), bold: true),
              ]))),
            ],
            const SizedBox(height: 18),
            Text('Exemple : 10 000 DH à 3 % pendant 18 mois donne 450,00 DH d’intérêts et 10 450,00 DH au total.', style: Theme.of(context).textTheme.bodySmall),
          ]),
        ),
      );

  Widget _numberField(TextEditingController controller, String label, String hint, IconData icon, {bool decimal = false}) => TextField(controller: controller, keyboardType: TextInputType.numberWithOptions(decimal: decimal), decoration: InputDecoration(labelText: label, hintText: hint, prefixIcon: Icon(icon)));
  Widget _message(IconData icon, String message, Color background, Color foreground) => Container(padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: background, borderRadius: BorderRadius.circular(14)), child: Row(children: [Icon(icon, color: foreground), const SizedBox(width: 10), Expanded(child: Text(message, style: TextStyle(color: foreground)))]));
  Widget _resultRow(String label, String value, {bool bold = false}) => Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(label, style: TextStyle(fontWeight: bold ? FontWeight.bold : FontWeight.normal)), Text(value, style: TextStyle(fontWeight: FontWeight.bold, fontSize: bold ? 18 : 15))]);
}
