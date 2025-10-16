import 'compte.dart';
import 'operation.dart';

class CompteCourant extends Compte {
  double decouvert;

  CompteCourant(int numero, String proprietaire, double solde, this.decouvert)
      : super(numero, proprietaire, solde);

  @override
  void retirer(double montant) {
    if (solde - montant >= -decouvert) {
      solde -= montant;
      operations.add(Operation("Retrait", montant));
    } else {
      print("❌ Retrait refusé : dépassement du découvert autorisé !");
    }
  }

  @override
  void calculerInteret() {
    print("Aucun intérêt pour le compte courant.");
  }
}
