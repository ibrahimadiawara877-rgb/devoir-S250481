import 'package:flutter/material.dart';

import '../models/telephone.dart';
import '../widget/telephone_image.dart';
import 'about_screen.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key, required this.telephone});

  final Telephone telephone;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Détail du téléphone',
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
        ),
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
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
          children: [
            SizedBox(height: 300, child: TelephoneImage(telephone: telephone)),
            const SizedBox(height: 23),
            Text(
              telephone.brand.toUpperCase(),
              style: const TextStyle(
                color: Color(0xFF19766D),
                letterSpacing: 1.5,
                fontWeight: FontWeight.w700,
                fontSize: 11,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              telephone.name,
              style: const TextStyle(
                color: Color(0xFF152D35),
                fontSize: 30,
                fontWeight: FontWeight.w800,
                letterSpacing: -.6,
              ),
            ),
            const SizedBox(height: 9),
            Text(
              telephone.price,
              style: const TextStyle(
                color: Color(0xFF19766D),
                fontSize: 20,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(17),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(19),
              ),
              child: Row(
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE9EFEB),
                      borderRadius: BorderRadius.circular(13),
                    ),
                    child: const Icon(
                      Icons.storage_rounded,
                      color: Color(0xFF19766D),
                    ),
                  ),
                  const SizedBox(width: 13),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'MÉMOIRE',
                        style: TextStyle(
                          color: Color(0xFF778383),
                          fontSize: 10,
                          letterSpacing: 1,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 3),
                      Text(
                        'Stockage interne',
                        style: TextStyle(
                          color: Color(0xFF152D35),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  Text(
                    telephone.memory,
                    style: const TextStyle(
                      color: Color(0xFF152D35),
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 23),
            const Text(
              'À propos de ce modèle',
              style: TextStyle(
                color: Color(0xFF152D35),
                fontSize: 17,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              telephone.description,
              style: const TextStyle(
                color: Color(0xFF778383),
                fontSize: 14,
                height: 1.6,
              ),
            ),
            const SizedBox(height: 22),
            OutlinedButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back_rounded, size: 18),
              label: const Text('Retour à la liste'),
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFF152D35),
                side: const BorderSide(color: Color(0xFFD6DEDA)),
                minimumSize: const Size.fromHeight(51),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
