import 'package:flutter/material.dart';

import 'about_screen.dart';
import 'catalog_screen.dart';
import '../widget/brand_logo.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const BrandLogo(compact: true),
        actions: [
          IconButton(
            tooltip: 'À propos',
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute<void>(builder: (_) => const AboutScreen()),
            ),
            icon: const Icon(Icons.info_outline_rounded),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 18, 24, 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(24, 29, 24, 24),
                decoration: BoxDecoration(
                  color: const Color(0xFFE9EFEB),
                  borderRadius: BorderRadius.circular(28),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 11,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: const Text(
                        'LA BOUTIQUE DU TÉLÉPHONE',
                        style: TextStyle(
                          fontSize: 10,
                          letterSpacing: 1.2,
                          color: Color(0xFF19766D),
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(height: 21),
                    const Text(
                      'Bienvenue chez\nIbra Store',
                      style: TextStyle(
                        fontSize: 34,
                        height: 1.1,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF152D35),
                        letterSpacing: -1.1,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Un Malien, un téléphone. Découvrez les modèles disponibles en boutique.',
                      style: TextStyle(
                        fontSize: 14,
                        height: 1.5,
                        color: Color(0xFF596A68),
                      ),
                    ),
                    const SizedBox(height: 22),
                    const Center(child: BrandLogo()),
                    const SizedBox(height: 22),
                    SizedBox(
                      width: double.infinity,
                      height: 54,
                      child: FilledButton.icon(
                        style: FilledButton.styleFrom(
                          backgroundColor: const Color(0xFF152D35),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute<void>(
                            builder: (_) => const CatalogScreen(),
                          ),
                        ),
                        icon: const Icon(Icons.arrow_forward_rounded, size: 19),
                        label: const Text(
                          'Voir le catalogue',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 15,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 27),
              const Text(
                'Un achat en toute confiance',
                style: TextStyle(
                  color: Color(0xFF152D35),
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 15),
              const Row(
                children: [
                  _TrustItem(
                    icon: Icons.verified_outlined,
                    title: 'Sélection\nsoignée',
                  ),
                  SizedBox(width: 10),
                  _TrustItem(
                    icon: Icons.price_check_rounded,
                    title: 'Prix\ntransparents',
                  ),
                  SizedBox(width: 10),
                  _TrustItem(
                    icon: Icons.support_agent_rounded,
                    title: 'Conseils\nen boutique',
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TrustItem extends StatelessWidget {
  const _TrustItem({required this.icon, required this.title});

  final IconData icon;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        height: 91,
        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(17),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: const Color(0xFF19766D), size: 21),
            const SizedBox(height: 7),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 10,
                height: 1.2,
                color: Color(0xFF152D35),
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
