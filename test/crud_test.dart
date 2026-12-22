import 'dart:async';

import 'package:activite_firebase/controllers/redacteur_controller.dart';
import 'package:activite_firebase/models/redacteur.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late FakeFirebaseFirestore firestore;
  late RedacteurController controller;

  setUp(() {
    firestore = FakeFirebaseFirestore();
    controller = RedacteurController(firestore: firestore);
  });

  test('CRUD complet et conversion du document', () async {
    await controller.ajouterRedacteur(' Jean ', ' Sport ');
    final ajout = await controller.redacteursStream.first;
    expect(ajout.docs, hasLength(1));
    final redacteur = Redacteur.fromFirestore(ajout.docs.single);
    expect(redacteur.nom, 'Jean');
    expect(redacteur.specialite, 'Sport');
    expect(redacteur.id, isNotEmpty);

    await controller.modifierRedacteur(redacteur.id, 'Jean', 'Culture');
    final modification = await controller.redacteursStream.first;
    expect(modification.docs.single.id, redacteur.id);
    expect(modification.docs.single.data()['specialite'], 'Culture');

    await controller.supprimerRedacteur(redacteur.id);
    expect((await controller.redacteursStream.first).docs, isEmpty);
  });

  test('flux notifie les changements sans nouvelle requête', () async {
    final flux = StreamIterator(controller.redacteursStream);
    try {
      expect(await flux.moveNext(), isTrue);
      expect(flux.current.docs, isEmpty);
      await controller.ajouterRedacteur('Marie', 'Culture');
      expect(await flux.moveNext(), isTrue);
      expect(flux.current.docs.single.data()['nom'], 'Marie');
    } finally {
      await flux.cancel();
    }
  }, timeout: const Timeout(Duration(seconds: 10)));

  test('le contrôleur refuse les champs vides', () async {
    await expectLater(
      controller.ajouterRedacteur('   ', 'Sport'),
      throwsArgumentError,
    );
    await expectLater(
      controller.ajouterRedacteur('Jean', ''),
      throwsArgumentError,
    );
    expect((await controller.redacteursStream.first).docs, isEmpty);
  });
}
