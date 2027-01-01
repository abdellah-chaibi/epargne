class Operation {
  const Operation({required this.libelle, required this.date, required this.type, required this.montant, required this.imageUrl});

  final String libelle;
  final String date;
  final String type;
  final double montant;
  final String imageUrl;

  bool get estDepot => type == 'Dépôt';
}
