import 'package:activite_firebase/models/redacteur.dart';
import 'package:activite_firebase/views/dialogues.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('toMap conserve les champs sans dupliquer id', () {
    const redacteur = Redacteur(id: 'abc', nom: 'Marie', specialite: 'Culture');
    expect(redacteur.toMap(), {'nom': 'Marie', 'specialite': 'Culture'});
  });

  test('validation refuse valeurs vides et espaces', () {
    expect(champObligatoire(null), isNotNull);
    expect(champObligatoire(''), isNotNull);
    expect(champObligatoire('   '), isNotNull);
    expect(champObligatoire('Jean'), isNull);
  });
}
