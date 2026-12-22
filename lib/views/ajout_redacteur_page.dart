import 'package:flutter/material.dart';

import '../controllers/redacteur_controller.dart';
import 'dialogues.dart';

class AjoutRedacteurPage extends StatefulWidget {
  const AjoutRedacteurPage({super.key, required this.controller});
  final RedacteurController controller;

  @override
  State<AjoutRedacteurPage> createState() => _AjoutRedacteurPageState();
}

class _AjoutRedacteurPageState extends State<AjoutRedacteurPage> {
  final _formKey = GlobalKey<FormState>();
  final _nomController = TextEditingController();
  final _specialiteController = TextEditingController();
  bool _enCours = false;

  Future<void> _ajouterRedacteur() async {
    if (_enCours || !_formKey.currentState!.validate()) return;
    setState(() => _enCours = true);
    try {
      await widget.controller.ajouterRedacteur(
        _nomController.text.trim(),
        _specialiteController.text.trim(),
      );
      if (!mounted) return;
      await afficherSucces(context, 'Rédacteur ajouté avec succès.');
      if (mounted) Navigator.of(context).pop();
    } catch (error) {
      if (mounted) {
        afficherErreur(
          context,
          "Impossible d'ajouter le rédacteur. Réessayez.",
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
        appBar: AppBar(title: const Text('Ajouter un rédacteur')),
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
                    textCapitalization: TextCapitalization.words,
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
                    onPressed: _enCours ? null : _ajouterRedacteur,
                    child: _enCours
                        ? const SizedBox.square(
                            dimension: 22,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Text('Ajouter'),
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
