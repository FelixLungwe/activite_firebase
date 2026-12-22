import 'package:flutter/material.dart';

String? champObligatoire(String? valeur) =>
    valeur == null || valeur.trim().isEmpty
    ? 'Ce champ est obligatoire.'
    : null;

Future<void> afficherSucces(BuildContext context, String message) async {
  await showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (dialogContext) => AlertDialog(
      title: const Text('Succès'),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(),
          child: const Text('OK'),
        ),
      ],
    ),
  );
}

void afficherErreur(BuildContext context, String message, Object erreur) {
  debugPrint('Erreur Firestore : $erreur');
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
}
