import 'package:flutter/material.dart';

import '../controllers/redacteur_controller.dart';
import '../models/redacteur.dart';
import 'dialogues.dart';

class SupprimerRedacteurPage extends StatelessWidget {
  const SupprimerRedacteurPage({
    super.key,
    required this.redacteur,
    required this.controller,
  });
  final Redacteur redacteur;
  final RedacteurController controller;

  @override
  Widget build(BuildContext context) =>
      _SuppressionConfirmation(redacteur: redacteur, controller: controller);
}

class _SuppressionConfirmation extends StatefulWidget {
  const _SuppressionConfirmation({
    required this.redacteur,
    required this.controller,
  });

  final Redacteur redacteur;
  final RedacteurController controller;

  @override
  State<_SuppressionConfirmation> createState() =>
      _SupprimerRedacteurPageState();
}

class _SupprimerRedacteurPageState extends State<_SuppressionConfirmation> {
  bool _enCours = false;

  Future<void> _supprimer() async {
    if (_enCours) return;
    setState(() => _enCours = true);
    try {
      await widget.controller.supprimerRedacteur(widget.redacteur.id);
      if (!mounted) return;
      await afficherSucces(context, 'Rédacteur supprimé avec succès.');
      if (mounted) Navigator.of(context).pop();
    } catch (error) {
      if (mounted) {
        afficherErreur(
          context,
          'Impossible de supprimer le rédacteur. Réessayez.',
          error,
        );
      }
    } finally {
      if (mounted) setState(() => _enCours = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !_enCours,
      child: Scaffold(
        appBar: AppBar(title: const Text('Supprimer le rédacteur')),
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Icon(
                    Icons.warning_amber_rounded,
                    size: 72,
                    color: Theme.of(context).colorScheme.error,
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Voulez-vous supprimer ${widget.redacteur.nom} ?',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.redacteur.specialite,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Cette opération est définitive.',
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Theme.of(context).colorScheme.error,
                      foregroundColor: Theme.of(context).colorScheme.onError,
                    ),
                    onPressed: _enCours ? null : _supprimer,
                    child: _enCours
                        ? const SizedBox.square(
                            dimension: 22,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Text('Supprimer le rédacteur'),
                  ),
                  OutlinedButton(
                    onPressed: _enCours
                        ? null
                        : () => Navigator.of(context).pop(),
                    child: const Text('Annuler'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
