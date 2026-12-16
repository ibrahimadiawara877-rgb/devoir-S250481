import 'package:flutter/material.dart';

void main() => runApp(const NovaTekApp());

const ink = Color(0xFF152D35);
const teal = Color(0xFF19766D);
const paper = Color.fromARGB(255, 202, 180, 69);
const muted = Color.fromARGB(255, 50, 146, 146);

class NovaTekApp extends StatelessWidget {
  const NovaTekApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'NovaTek — Boutique mobile',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: paper,
      colorScheme: ColorScheme.fromSeed(seedColor: teal, surface: paper),
      fontFamily: 'Roboto',
      appBarTheme: const AppBarTheme(
        backgroundColor: paper,
        foregroundColor: ink,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
      ),
    ),
    home: const HomePage(),
  );
}

class PhoneProduct {
  const PhoneProduct({
    required this.name,
    required this.brand,
    required this.price,
    required this.memory,
    required this.description,
    required this.color,
    required this.accent,
    required this.tag,
  });

  final String name, brand, price, memory, description, tag;
  final Color color, accent;
}

const products = <PhoneProduct>[
  PhoneProduct(
    name: 'iPhone 15',
    brand: 'Apple',
    price: '699 000 FCFA',
    memory: '128 Go',
    description: 'Un écran lumineux, un appareil photo précis et une autonomie pensée pour vous suivre toute la journée.',
    color: Color(0xFFE8E2D8),
    accent: Color(0xFFB4A58D),
    tag: 'POPULAIRE',
  ),
  PhoneProduct(
    name: 'Galaxy S24',
    brand: 'Samsung',
    price: '749 000 FCFA',
    memory: '256 Go',
    description: 'Un format élégant, des couleurs éclatantes et toute la fluidité Galaxy dans votre poche.',
    color: Color(0xFFDDE5E0),
    accent: Color(0xFF98B1A6),
    tag: 'NOUVEAU',
  ),
  PhoneProduct(
    name: 'Redmi Note 13',
    brand: 'Xiaomi',
    price: '189 000 FCFA',
    memory: '256 Go',
    description: 'Un grand écran AMOLED et une belle capacité de stockage à un prix tout doux.',
    color: Color(0xFFE9DFD5),
    accent: Color(0xFFC69F81),
    tag: 'BON PLAN',
  ),
  PhoneProduct(
    name: 'iPhone 13',
    brand: 'Apple',
    price: '429 000 FCFA',
    memory: '128 Go',
    description: 'Le savoir-faire Apple dans un modèle fiable, agréable à utiliser et toujours aussi performant.',
    color: Color(0xFFE5E0EA),
    accent: Color(0xFFAA9BBE),
    tag: 'DISPONIBLE',
  ),
  PhoneProduct(
    name: 'Galaxy A55',
    brand: 'Samsung',
    price: '329 000 FCFA',
    memory: '256 Go',
    description: 'Un compagnon polyvalent avec un bel écran, un design soigné et une batterie généreuse.',
    color: Color(0xFFDCE4E8),
    accent: Color(0xFF93AAB8),
    tag: 'COUP DE CŒUR',
  ),
  PhoneProduct(
    name: 'Poco X6 Pro',
    brand: 'Xiaomi',
    price: '279 000 FCFA',
    memory: '512 Go',
    description: 'De la puissance pour vos applications et vos jeux, avec beaucoup d’espace pour vos souvenirs.',
    color: Color(0xFFE8E5D8),
    accent: Color(0xFFB4B08C),
    tag: '512 GO',
  ),
];

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void _openAbout(BuildContext context) =>
      Navigator.of(context)
          .push(MaterialPageRoute<void>(builder: (_) => const AboutPage()));

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const BrandMark(compact: true),
      actions: [
        IconButton(
          tooltip: 'À propos',
          onPressed: () => _openAbout(context),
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
                      'VOTRE BOUTIQUE MOBILE',
                      style: TextStyle(
                        fontSize: 10,
                        letterSpacing: 1.2,
                        color: teal,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(height: 21),
                  const Text(
                    'Le bon téléphone,\nau bon endroit.',
                    style: TextStyle(
                      fontSize: 34,
                      height: 1.1,
                      fontWeight: FontWeight.w700,
                      color: ink,
                      letterSpacing: -1.1,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Découvrez une sélection de modèles choisis pour vous.',
                    style: TextStyle(
                      fontSize: 14,
                      height: 1.5,
                      color: Color(0xFF596A68),
                    ),
                  ),
                  const SizedBox(height: 22),
                  const Center(child: BrandMark()),
                  const SizedBox(height: 22),
                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: FilledButton.icon(
                      style: FilledButton.styleFrom(
                        backgroundColor: ink,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      onPressed: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const CatalogPage(),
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
                color: ink,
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

class BrandMark extends StatelessWidget {
  const BrandMark({super.key, this.compact = false});
  final bool compact;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Container(
        width: compact ? 34 : 76,
        height: compact ? 34 : 76,
        decoration: BoxDecoration(
          color: ink,
          borderRadius: BorderRadius.circular(compact ? 11 : 24),
        ),
        child: Icon(
          Icons.phone_iphone_rounded,
          color: const Color(0xFFB7D9C9),
          size: compact ? 20 : 42,
        ),
      ),
      SizedBox(width: compact ? 9 : 13),
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'NOVATEK',
            style: TextStyle(
              color: ink,
              fontSize: compact ? 16 : 23,
              fontWeight: FontWeight.w800,
              letterSpacing: compact ? 1.2 : 2.1,
            ),
          ),
          if (!compact)
            const Text(
              'LA TECHNOLOGIE, TOUT SIMPLEMENT',
              style: TextStyle(
                color: muted,
                fontSize: 8,
                letterSpacing: 1.1,
                fontWeight: FontWeight.w600,
              ),
            ),
        ],
      ),
    ],
  );
}

class _TrustItem extends StatelessWidget {
  const _TrustItem({required this.icon, required this.title});
  final IconData icon;
  final String title;
  @override
  Widget build(BuildContext context) => Expanded(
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
          Icon(icon, color: teal, size: 21),
          const SizedBox(height: 7),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 10,
              height: 1.2,
              color: ink,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    ),
  );
}

class CatalogPage extends StatelessWidget {
  const CatalogPage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text(
        'Notre catalogue',
        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
      ),
      actions: [
        IconButton(
          tooltip: 'À propos',
          onPressed: () => Navigator.of(context)
              .push(MaterialPageRoute<void>(builder: (_) => const AboutPage())),
          icon: const Icon(Icons.info_outline_rounded),
        ),
        const SizedBox(width: 8),
      ],
    ),
    body: CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 7, 20, 28),
          sliver: SliverList.list(
            children: [
              const Text(
                'Trouvez celui qui vous ressemble.',
                style: TextStyle(color: muted, fontSize: 14),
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
                      color: teal,
                    ),
                    const SizedBox(width: 9),
                    Text(
                      '${products.length} modèles disponibles',
                      style: const TextStyle(
                        color: ink,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 17),
            ],
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 30),
          sliver: SliverGrid.builder(
            itemCount: products.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 13,
              crossAxisSpacing: 13,
              childAspectRatio: .66,
            ),
            itemBuilder: (context, index) =>
                ProductCard(product: products[index]),
          ),
        ),
      ],
    ),
  );
}

class ProductCard extends StatelessWidget {
  const ProductCard({super.key, required this.product});
  final PhoneProduct product;
  @override
  Widget build(BuildContext context) => Material(
    color: Colors.white,
    borderRadius: BorderRadius.circular(20),
    child: InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => ProductDetailPage(product: product),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                children: [
                  Positioned.fill(child: PhoneArtwork(product: product)),
                  Positioned(
                    top: 8,
                    left: 7,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 7,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: .92),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        product.tag,
                        style: const TextStyle(
                          fontSize: 8,
                          letterSpacing: .3,
                          color: teal,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Text(
              product.brand.toUpperCase(),
              style: const TextStyle(
                color: muted,
                fontSize: 9,
                letterSpacing: 1,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              product.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: ink,
                fontSize: 14,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              product.price,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: teal,
                fontSize: 11,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 3),
            const Row(
              children: [
                Text(
                  'Voir le détail',
                  style: TextStyle(color: muted, fontSize: 10),
                ),
                SizedBox(width: 3),
                Icon(Icons.arrow_forward_rounded, size: 12, color: muted),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}

class PhoneArtwork extends StatelessWidget {
  const PhoneArtwork({super.key, required this.product});
  final PhoneProduct product;
  @override
  Widget build(BuildContext context) => Container(
    decoration: BoxDecoration(
      color: product.color,
      borderRadius: BorderRadius.circular(15),
    ),
    child: Center(
      child: Container(
        width: 77,
        height: 137,
        padding: const EdgeInsets.all(5),
        decoration: BoxDecoration(
          color: const Color(0xFF20292C),
          borderRadius: BorderRadius.circular(19),
          boxShadow: [
            BoxShadow(
              color: ink.withValues(alpha: .20),
              blurRadius: 12,
              offset: const Offset(3, 7),
            ),
          ],
        ),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                product.accent.withValues(alpha: .9),
                product.color,
                Colors.white.withValues(alpha: .55),
              ],
            ),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Stack(
            alignment: Alignment.topCenter,
            children: [
              Positioned(
                top: 5,
                child: Container(
                  width: 26,
                  height: 7,
                  decoration: BoxDecoration(
                    color: const Color(0xFF20292C),
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
              Positioned(
                left: 8,
                top: 12,
                child: Column(
                  children: List.generate(
                    3,
                    (index) => Container(
                      margin: const EdgeInsets.only(bottom: 4),
                      width: 13,
                      height: 13,
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 50, 81, 87),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: const Color.fromARGB(
                            255,
                            206,
                            132,
                            132,
                          ).withValues(alpha: .55),
                          width: 1.5,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: 10,
                right: 9,
                child: Icon(
                  Icons.auto_awesome_rounded,
                  size: 15,
                  color: Colors.white.withValues(alpha: .7),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

class ProductDetailPage extends StatelessWidget {
  const ProductDetailPage({super.key, required this.product});
  final PhoneProduct product;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      leading: IconButton(
        tooltip: 'Retour au catalogue',
        onPressed: () => Navigator.of(context).pop(),
        icon: const Icon(Icons.arrow_back_rounded),
      ),
      title: const Text(
        'Détail du téléphone',
        style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
      ),
      actions: [
        IconButton(
          tooltip: 'À propos',
          onPressed: () => Navigator.of(context)
              .push(MaterialPageRoute<void>(builder: (_) => const AboutPage())),
          icon: const Icon(Icons.info_outline_rounded),
        ),
        const SizedBox(width: 8),
      ],
    ),
    body: SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          SizedBox(height: 300, child: PhoneArtwork(product: product)),
          const SizedBox(height: 23),
          Text(
            product.brand.toUpperCase(),
            style: const TextStyle(
              color: teal,
              letterSpacing: 1.5,
              fontWeight: FontWeight.w700,
              fontSize: 11,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            product.name,
            style: const TextStyle(
              color: ink,
              fontSize: 30,
              fontWeight: FontWeight.w800,
              letterSpacing: -.6,
            ),
          ),
          const SizedBox(height: 9),
          Text(
            product.price,
            style: const TextStyle(
              color: teal,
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
                  child: const Icon(Icons.storage_rounded, color: teal),
                ),
                const SizedBox(width: 13),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'MÉMOIRE',
                      style: TextStyle(
                        color: muted,
                        fontSize: 10,
                        letterSpacing: 1,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 3),
                    Text(
                      'Stockage interne',
                      style: TextStyle(color: ink, fontSize: 12),
                    ),
                  ],
                ),
                const Spacer(),
                Text(
                  product.memory,
                  style: const TextStyle(
                    color: ink,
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
              color: ink,
              fontSize: 17,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            product.description,
            style: const TextStyle(color: muted, fontSize: 14, height: 1.6),
          ),
          const SizedBox(height: 22),
          OutlinedButton.icon(
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(Icons.arrow_back_rounded, size: 18),
            label: const Text('Retour à la liste'),
            style: OutlinedButton.styleFrom(
              foregroundColor: ink,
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

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text(
        'À propos de NovaTek',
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
              BrandMark(),
              SizedBox(height: 14),
              Text(
                'La technologie, tout simplement.',
                textAlign: TextAlign.center,
                style: TextStyle(color: muted, fontSize: 13),
              ),
            ],
          ),
        ),
        const SizedBox(height: 23),
        const Text(
          'Passez nous voir',
          style: TextStyle(
            color: ink,
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 14),
        const _ContactCard(
          icon: Icons.location_on_outlined,
          title: 'Adresse',
          lines: ['Avenue de la République', 'Dakar, Sénégal'],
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
          lines: ['+221 77 123 45 67', 'Nous sommes là pour vous conseiller'],
        ),
        const SizedBox(height: 20),
        const Text(
          'Une question sur un modèle ? Notre équipe vous accueille en boutique et vous aide à trouver le téléphone qui vous convient.',
          style: TextStyle(color: muted, height: 1.55, fontSize: 13),
        ),
      ],
    ),
  );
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
  Widget build(BuildContext context) => Container(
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
          child: Icon(icon, color: teal, size: 21),
        ),
        const SizedBox(width: 13),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: ink,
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
                      color: muted,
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
