import 'operation.dart';

abstract class Compte {
  int numero;
  String proprietaire;
  double _solde;
  List<Operation> _operations = [];

  Compte(this.numero, this.proprietaire, this._solde);

  double get solde => _solde;
  set solde(double value) => _solde = value;

  List<Operation> get operations => _operations;

  void deposer(double montant) {
    _solde += montant;
    _operations.add(Operation("Dépôt", montant));
  }

  void afficherHistorique() {
    print("Historique du compte $numero :");
    for (var op in _operations) {
      print(" - $op");
    }
  }

  void afficherDetails() {
    print("Numéro : $numero | Propriétaire : $proprietaire | Solde : $_solde DH");
  }

  void retirer(double montant);
  void calculerInteret();
}
