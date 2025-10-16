import 'compte.dart';

class Banque {
  String nom;
  List<Compte> comptes = [];

  Banque(this.nom);

  void ajouterCompte(Compte compte) {
    comptes.add(compte);
    print("✅ Compte ajouté pour ${compte.proprietaire}");
  }

  Compte rechercherCompte(int numero) {
    return comptes.firstWhere(
      (c) => c.numero == numero,
      orElse: () => throw Exception("Compte non trouvé !"),
    );
  }

  void effectuerDepot(int numero, double montant) {
    try {
      var compte = rechercherCompte(numero);
      compte.deposer(montant);
      print("✅ Dépôt de $montant DH effectué sur le compte $numero");
    } catch (e) {
      print(e);
    }
  }

  void effectuerRetrait(int numero, double montant) {
    try {
      var compte = rechercherCompte(numero);
      compte.retirer(montant);
      print("✅ Retrait de $montant DH effectué sur le compte $numero");
    } catch (e) {
      print(e);
    }
  }

  void afficherOperationsCompte(int numero) {
    try {
      var compte = rechercherCompte(numero);
      compte.afficherHistorique();
    } catch (e) {
      print(e);
    }
  }

  void afficherComptes() {
    print("📘 Liste des comptes de la banque $nom :");
    for (var c in comptes) {
      c.afficherDetails();
    }
  }
}
