import 'package:flutter/material.dart';

import '../controllers/redacteur_controller.dart';
import '../models/redacteur.dart';
import 'dialogues.dart';

class ModifierRedacteurPage extends StatefulWidget {
  const ModifierRedacteurPage({
    super.key,
    required this.redacteur,
    required this.controller,
  });
  final Redacteur redacteur;
  final RedacteurController controller;

  @override
  State<ModifierRedacteurPage> createState() => _ModifierRedacteurPageState();
}

class _ModifierRedacteurPageState extends State<ModifierRedacteurPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nomController;
  late final TextEditingController _specialiteController;
  bool _enCours = false;

  @override
  void initState() {
    super.initState();
    _nomController = TextEditingController(text: widget.redacteur.nom);
    _specialiteController = TextEditingController(
      text: widget.redacteur.specialite,
    );
  }

  Future<void> _enregistrerModifications() async {
    if (_enCours || !_formKey.currentState!.validate()) return;
    setState(() => _enCours = true);
    try {
      await widget.controller.modifierRedacteur(
        widget.redacteur.id,
        _nomController.text.trim(),
        _specialiteController.text.trim(),
      );
      if (!mounted) return;
      await afficherSucces(context, 'Rédacteur modifié avec succès.');
      if (mounted) Navigator.of(context).pop();
    } catch (error) {
      if (mounted) {
        afficherErreur(
          context,
          'Impossible de modifier le rédacteur. Réessayez.',
          error,
        );
      }
    } finally {
      if (mounted) setState(() => _enCours = false);
    }
  }

  @override
  void dispose() {
    _nomController.dispose();
    _specialiteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !_enCours,
      child: Scaffold(
        appBar: AppBar(title: const Text('Modifier le rédacteur')),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextFormField(
                    controller: _nomController,
                    decoration: const InputDecoration(
                      labelText: 'Nom',
                      prefixIcon: Icon(Icons.person_outline),
                    ),
                    validator: champObligatoire,
                    enabled: !_enCours,
                    textInputAction: TextInputAction.next,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _specialiteController,
                    decoration: const InputDecoration(
                      labelText: 'Spécialité',
                      prefixIcon: Icon(Icons.work_outline),
                    ),
                    validator: champObligatoire,
                    enabled: !_enCours,
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: _enCours ? null : _enregistrerModifications,
                    child: _enCours
                        ? const SizedBox.square(
                            dimension: 22,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Text('Enregistrer'),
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
