import 'compte.dart';
import 'operation.dart';

class CompteEpargne extends Compte {
  double tauxInteret;

  CompteEpargne(int numero, String proprietaire, double solde, this.tauxInteret)
      : super(numero, proprietaire, solde);

  @override
  void retirer(double montant) {
    if (montant <= solde) {
      solde -= montant;
      operations.add(Operation("Retrait", montant));
    } else {
      print("❌ Retrait refusé : solde insuffisant !");
    }
  }

  @override
  void calculerInteret() {
    double interet = solde * tauxInteret / 100;
    solde += interet;
    operations.add(Operation("Intérêt", interet));
    print("💰 Intérêts ajoutés : $interet DH");
  }
}
