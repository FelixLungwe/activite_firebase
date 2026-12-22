import 'package:flutter/material.dart';

class SectionService extends StatelessWidget {
  const SectionService({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Nos rubriques', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          const Row(
            children: [
              Expanded(
                child: _Rubrique(titre: 'Sport', image: 'sport.png'),
              ),
              SizedBox(width: 12),
              Expanded(
                child: _Rubrique(
                  titre: 'Technologie',
                  image: 'technologie.png',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Rubrique extends StatelessWidget {
  const _Rubrique({required this.titre, required this.image});
  final String titre;
  final String image;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      margin: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 16 / 10,
            child: Image.asset('assets/images/$image', fit: BoxFit.cover),
          ),
          Padding(padding: const EdgeInsets.all(12), child: Text(titre)),
        ],
      ),
    );
  }
}
