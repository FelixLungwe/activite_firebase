import 'package:activite_firebase/controllers/redacteur_controller.dart';
import 'package:activite_firebase/views/ajout_redacteur_page.dart';
import 'package:activite_firebase/views/modifier_redacteur_page.dart';
import 'package:activite_firebase/views/supprimer_redacteur_page.dart';
import 'package:activite_firebase/models/redacteur.dart';
import 'package:activite_firebase/main.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late FakeFirebaseFirestore firestore;
  late RedacteurController controller;
  setUp(() {
    firestore = FakeFirebaseFirestore();
    controller = RedacteurController(firestore: firestore);
  });

  testWidgets('accueil et navigation vers formulaire', (tester) async {
    await tester.pumpWidget(MonApplication(controller: controller));
    await tester.tap(find.byTooltip('Open navigation menu'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ajouter un rédacteur'));
    await tester.pumpAndSettle();
    expect(find.byType(AjoutRedacteurPage), findsOneWidget);
    await tester.tap(find.text('Ajouter'));
    await tester.pumpAndSettle();
    expect(find.text('Ce champ est obligatoire.'), findsNWidgets(2));
  });

  testWidgets('modification a des champs préremplis', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: ModifierRedacteurPage(
          redacteur: const Redacteur(
            id: 'abc',
            nom: 'Marie',
            specialite: 'Culture',
          ),
          controller: controller,
        ),
      ),
    );
    expect(find.widgetWithText(TextFormField, 'Marie'), findsOneWidget);
    expect(find.widgetWithText(TextFormField, 'Culture'), findsOneWidget);
  });

  testWidgets('suppression demande une confirmation explicite', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: SupprimerRedacteurPage(
          redacteur: const Redacteur(
            id: 'abc',
            nom: 'Marie',
            specialite: 'Culture',
          ),
          controller: controller,
        ),
      ),
    );
    expect(find.text('Voulez-vous supprimer Marie ?'), findsOneWidget);
    expect(find.text('Annuler'), findsOneWidget);
    expect(find.text('Supprimer le rédacteur'), findsNWidgets(2));
  });
}
