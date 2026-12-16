import 'package:flutter/material.dart';

import '../widget/brand_logo.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'À propos d’Ibra Store',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(22),
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: const Color(0xFFE9EFEB),
              borderRadius: BorderRadius.circular(24),
            ),
            child: const Column(
              children: [
                BrandLogo(),
                SizedBox(height: 14),
                Text(
                  'Un Malien, un téléphone.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Color(0xFF778383), fontSize: 13),
                ),
              ],
            ),
          ),
          const SizedBox(height: 23),
          const Text(
            'Passez nous voir',
            style: TextStyle(
              color: Color(0xFF152D35),
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 14),
          const _ContactCard(
            icon: Icons.location_on_outlined,
            title: 'Adresse',
            lines: ['Bamako, Mali', 'Adresse à compléter'],
          ),
          const SizedBox(height: 11),
          const _ContactCard(
            icon: Icons.schedule_rounded,
            title: 'Horaires',
            lines: ['Lundi – samedi', '09 h 00 – 19 h 00'],
          ),
          const SizedBox(height: 11),
          const _ContactCard(
            icon: Icons.call_outlined,
            title: 'Téléphone',
            lines: ['+223 70 00 00 00', 'Nous sommes là pour vous conseiller'],
          ),
          const SizedBox(height: 20),
          const Text(
            'Une question sur un modèle ? Notre équipe vous accueille en boutique et vous aide à trouver le téléphone qui vous convient.',
            style: TextStyle(
              color: Color(0xFF778383),
              height: 1.55,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}

class _ContactCard extends StatelessWidget {
  const _ContactCard({
    required this.icon,
    required this.title,
    required this.lines,
  });

  final IconData icon;
  final String title;
  final List<String> lines;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: const Color(0xFFE9EFEB),
              borderRadius: BorderRadius.circular(13),
            ),
            child: Icon(icon, color: const Color(0xFF19766D), size: 21),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Color(0xFF152D35),
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 5),
                ...lines.map(
                  (line) => Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Text(
                      line,
                      style: const TextStyle(
                        color: Color(0xFF778383),
                        height: 1.35,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
