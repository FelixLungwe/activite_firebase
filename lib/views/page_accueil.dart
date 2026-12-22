import 'package:flutter/material.dart';

import '../controllers/redacteur_controller.dart';
import '../widgets/section_icone.dart';
import '../widgets/section_service.dart';
import '../widgets/section_texte.dart';
import '../widgets/section_titre.dart';
import 'ajout_redacteur_page.dart';
import 'redacteur_info_page.dart';

class PageAccueil extends StatelessWidget {
  const PageAccueil({super.key, required this.controller});

  final RedacteurController controller;

  void _ouvrir(BuildContext context, Widget page) {
    final navigator = Navigator.of(context);
    navigator.pop(); // Ferme le Drawer.
    navigator.push(MaterialPageRoute<void>(builder: (_) => page));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Magazine Infos')),
      drawer: Drawer(
        child: SafeArea(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              DrawerHeader(
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary,
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Icon(Icons.newspaper, color: Colors.white, size: 36),
                    SizedBox(height: 12),
                    Text(
                      'Magazine Infos',
                      style: TextStyle(color: Colors.white, fontSize: 23),
                    ),
                  ],
                ),
              ),
              ListTile(
                leading: const Icon(Icons.person_add_alt_1),
                title: const Text('Ajouter un rédacteur'),
                onTap: () => _ouvrir(
                  context,
                  AjoutRedacteurPage(controller: controller),
                ),
              ),
              ListTile(
                leading: const Icon(Icons.groups_outlined),
                title: const Text('Informations des rédacteurs'),
                onTap: () =>
                    _ouvrir(context, RedacteurInfoPage(controller: controller)),
              ),
            ],
          ),
        ),
      ),
      body: ListView(
        children: [
          Image.asset(
            'assets/images/couverture.png',
            height: 210,
            width: double.infinity,
            fit: BoxFit.cover,
            semanticLabel: 'Illustration de magazines',
          ),
          const SectionTitre(),
          const SectionTexte(),
          const SectionIcone(),
          const SectionService(),
        ],
      ),
    );
  }
}
