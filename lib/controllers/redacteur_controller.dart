import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/redacteur.dart';

/// Toutes les requêtes Firestore sont centralisées ici.
class RedacteurController {
  RedacteurController({FirebaseFirestore? firestore})
    : _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _firestore;
  CollectionReference<Map<String, dynamic>> get _collection =>
      _firestore.collection('redacteurs');

  Stream<QuerySnapshot<Map<String, dynamic>>> get redacteursStream =>
      _collection.snapshots();

  static String _valider(String valeur, String champ) {
    final propre = valeur.trim();
    if (propre.isEmpty) {
      throw ArgumentError('$champ obligatoire.');
    }
    return propre;
  }

  Future<void> ajouterRedacteur(String nom, String specialite) async {
    final redacteur = Redacteur(
      id: '',
      nom: _valider(nom, 'Nom'),
      specialite: _valider(specialite, 'Spécialité'),
    );
    await _collection.add(redacteur.toMap());
  }

  Future<void> modifierRedacteur(
    String id,
    String nom,
    String specialite,
  ) async {
    final redacteur = Redacteur(
      id: _valider(id, 'Identifiant'),
      nom: _valider(nom, 'Nom'),
      specialite: _valider(specialite, 'Spécialité'),
    );
    await _collection.doc(redacteur.id).update(redacteur.toMap());
  }

  Future<void> supprimerRedacteur(String id) async {
    await _collection.doc(_valider(id, 'Identifiant')).delete();
  }
}
