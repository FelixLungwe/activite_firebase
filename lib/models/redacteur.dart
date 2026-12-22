import 'package:cloud_firestore/cloud_firestore.dart';

class Redacteur {
  final String id;
  final String nom;
  final String specialite;

  const Redacteur({
    required this.id,
    required this.nom,
    required this.specialite,
  });

  factory Redacteur.fromFirestore(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data() ?? <String, dynamic>{};
    return Redacteur(
      id: doc.id,
      nom: data['nom'] is String ? data['nom'] as String : '',
      specialite: data['specialite'] is String
          ? data['specialite'] as String
          : '',
    );
  }

  Map<String, dynamic> toMap() => {'nom': nom, 'specialite': specialite};
}
