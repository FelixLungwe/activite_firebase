import 'package:flutter/material.dart';

class SectionTexte extends StatelessWidget {
  const SectionTexte({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.fromLTRB(20, 8, 20, 16),
      child: Text(
        'Magazine Infos est un magazine numérique consacré aux actualités '
        'et aux sujets qui façonnent notre quotidien. Notre équipe de '
        'rédacteurs partage des articles pour informer et faire découvrir '
        'de nouvelles perspectives.',
      ),
    );
  }
}
