import 'package:gestion_comptes/banque.dart';
import 'package:gestion_comptes/CompteCourant.dart';
import 'package:gestion_comptes/CompteEpargne.dart';

void main() {
  var banque = Banque("Banque du Maroc");

  var c1 = CompteCourant(1, "Othmane", 2000.0, 500.0);
  var c2 = CompteEpargne(2, "Amine", 3000.0, 3.5);

  banque.ajouterCompte(c1);
  banque.ajouterCompte(c2);

  banque.effectuerDepot(1, 1000);
  banque.effectuerRetrait(1, 2500);
  banque.effectuerRetrait(1, 700);

  banque.effectuerDepot(2, 500);
  banque.effectuerRetrait(2, 4000);
  c2.calculerInteret();

  print("\n----------------------------------\n");
  banque.afficherComptes();

  print("\n----------------------------------\n");
  banque.afficherOperationsCompte(1);
  banque.afficherOperationsCompte(2);
}
