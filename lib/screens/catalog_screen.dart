import 'package:flutter/material.dart';

import '../models/telephone_data.dart';
import '../widget/telephone_card.dart';
import 'about_screen.dart';

class CatalogScreen extends StatelessWidget {
  const CatalogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Notre catalogue',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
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
      body: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 7, 20, 18),
            sliver: SliverList.list(
              children: [
                const Text(
                  'Trouvez celui qui vous ressemble.',
                  style: TextStyle(color: Color(0xFF778383), fontSize: 14),
                ),
                const SizedBox(height: 18),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE9EFEB),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.local_mall_outlined,
                        size: 19,
                        color: Color(0xFF19766D),
                      ),
                      const SizedBox(width: 9),
                      Text(
                        '${telephones.length} modèles disponibles',
                        style: const TextStyle(
                          color: Color(0xFF152D35),
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 30),
            sliver: SliverGrid.builder(
              itemCount: telephones.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 13,
                crossAxisSpacing: 13,
                childAspectRatio: .66,
              ),
              itemBuilder: (context, index) =>
                  TelephoneCard(telephone: telephones[index]),
            ),
          ),
        ],
      ),
    );
  }
}
