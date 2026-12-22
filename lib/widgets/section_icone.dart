import 'package:flutter/material.dart';

class SectionIcone extends StatelessWidget {
  const SectionIcone({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _Element(icone: Icons.phone_outlined, libelle: 'Tel'),
        _Element(icone: Icons.mail_outline, libelle: 'Mail'),
        _Element(icone: Icons.share_outlined, libelle: 'Partage'),
      ],
    );
  }
}

class _Element extends StatelessWidget {
  const _Element({required this.icone, required this.libelle});
  final IconData icone;
  final String libelle;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icone, color: Theme.of(context).colorScheme.primary, size: 28),
        const SizedBox(height: 5),
        Text(libelle),
      ],
    );
  }
}
