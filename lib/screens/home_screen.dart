import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/content_item.dart';
import '../widgets/top10_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHero(context),
            _buildEspnSection(context),
            const SizedBox(height: 48),
            _buildTop10Section(context),
            const SizedBox(height: 40),
            _buildRecentlyAdded(context),
            const SizedBox(height: 48),
            _buildPlansSection(context),
            const SizedBox(height: 48),
            _buildFaqSection(context),
            _buildFooter(context),
          ],
        ),
      ),
    );
  }

  Widget _buildHero(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 700;

    return Stack(
      children: [
        SizedBox(
          height: 500,
          width: double.infinity,
          child: CachedNetworkImage(
            imageUrl:
                'https://edicion.parentesis.com/imagesPosts/maleficent_2_mini.jpg',
            fit: BoxFit.cover,
            alignment: Alignment.centerRight,
            errorWidget: (_, __, ___) =>
                Container(color: const Color(0xFF0A0A1A)),
          ),
        ),
        Positioned.fill(
          child: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.centerRight,
                end: Alignment.centerLeft,
                colors: [Colors.transparent, Color(0xF00A0A1A)],
                stops: [0.25, 0.75],
              ),
            ),
          ),
        ),
        Positioned.fill(
          child: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.transparent, Color(0xFF0A0A1A)],
                stops: [0.6, 1.0],
              ),
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: isWide ? 48 : 20,
            vertical: 16,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CachedNetworkImage(
                    imageUrl:
                        'https://upload.wikimedia.org/wikipedia/commons/3/3e/Disney%2B_logo.svg',
                    height: 36,
                    errorWidget: (_, __, ___) => const Text(
                      'Disney+',
                      style: TextStyle(
                        fontFamily: 'AlumniSansSC',
                        fontSize: 28,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {},
                    child: const Text('INICIAR SESIÓN'),
                  ),
                ],
              ),
              const SizedBox(height: 100),
              SizedBox(
                width: isWide ? 520 : double.infinity,
                child: Text(
                  'Series exclusivas, éxitos del cine, el deporte de ESPN y más',
                  style: Theme.of(context).textTheme.headlineLarge,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Ingresa tu correo para comenzar',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 20),
              isWide
                  ? Row(
                      children: [
                        SizedBox(width: 300, child: _buildEmailField()),
                        const SizedBox(width: 8),
                        ElevatedButton(
                          onPressed: () =>
                              Navigator.pushNamed(context, '/plans'),
                          child: const Text('SUSCRIBIRME AHORA'),
                        ),
                      ],
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _buildEmailField(),
                        const SizedBox(height: 8),
                        ElevatedButton(
                          onPressed: () =>
                              Navigator.pushNamed(context, '/plans'),
                          child: const Text('SUSCRIBIRME AHORA'),
                        ),
                      ],
                    ),
              const SizedBox(height: 12),
              RichText(
                text: const TextSpan(
                  style: TextStyle(
                    fontFamily: 'RobotoCondensed',
                    fontSize: 13,
                    color: Colors.white60,
                  ),
                  children: [
                    TextSpan(text: 'Ahorra desde 30% en '),
                    TextSpan(
                      text: 'Disney+ Premium Anual.',
                      style: TextStyle(
                        color: Colors.white,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Ver detalles de los planes',
                style: TextStyle(
                  fontFamily: 'RobotoCondensed',
                  fontSize: 13,
                  color: Colors.white,
                  decoration: TextDecoration.underline,
                ),
              ),
              const SizedBox(height: 28),
              _buildBrandsRow(),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildEmailField() {
    return TextField(
      controller: _emailController,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: 'Correo electrónico',
        hintStyle: const TextStyle(color: Colors.white38),
        filled: true,
        fillColor: Colors.white12,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
      ),
    );
  }

  Widget _buildBrandsRow() {
    final brands = [
      {'name': 'Disney',    'url': 'https://upload.wikimedia.org/wikipedia/commons/6/6c/Disney_wordmark.svg',          'color': Colors.white},
      {'name': 'PIXAR',     'url': 'https://upload.wikimedia.org/wikipedia/commons/7/71/Pixar_logo.png',               'color': Colors.white},
      {'name': 'MARVEL',    'url': 'https://upload.wikimedia.org/wikipedia/commons/b/b9/Marvel_Logo.svg',              'color': Colors.red},
      {'name': 'STAR WARS', 'url': 'https://upload.wikimedia.org/wikipedia/commons/6/6c/Star_Wars_Logo.svg',           'color': Colors.white},
      {'name': 'NAT GEO',   'url': 'https://upload.wikimedia.org/wikipedia/commons/4/40/National_Geographic_Logo.svg', 'color': Colors.yellow},
      {'name': 'ESPN',      'url': 'https://upload.wikimedia.org/wikipedia/commons/2/2f/ESPN_wordmark.svg',            'color': Colors.yellow},
      {'name': 'hulu',      'url': 'https://upload.wikimedia.org/wikipedia/commons/e/e4/Hulu_Logo.svg',                'color': Colors.green},
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(brands.length, (i) {
          final brand = brands[i];
          return Row(
            children: [
              SizedBox(
                height: 20,
                child: CachedNetworkImage(
                  imageUrl: brand['url'] as String,
                  fit: BoxFit.contain,
                  errorWidget: (_, __, ___) => Text(
                    brand['name'] as String,
                    style: TextStyle(
                      fontFamily: 'AlumniSansSC',
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: brand['color'] as Color,
                    ),
                  ),
                ),
              ),
              if (i < brands.length - 1)
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10),
                  child: Text(
                    '+',
                    style: TextStyle(color: Colors.white38, fontSize: 16),
                  ),
                ),
            ],
          );
        }),
      ),
    );
  }

  Widget _buildEspnSection(BuildContext context) {
    final sports = [
      {'name': 'Champions\nLeague', 'url': 'https://ichef.bbci.co.uk/images/ic/1200x675/p0m5wskq.jpg'},
      {'name': 'Roland\nGarros',    'url': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS1Mm5J589X2WYtaT6Qe1gjJaE-CHjc_GJBDw&s'},
      {'name': 'Libertadores',      'url': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQMl64JUrTtJQZhGPwDd31P87fCXsTO96jhgQ&s'},
      {'name': 'NBA',               'url': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSkoRLvG4IyraJehRSXioqRJq8bm0Q7dbUoOw&s'},
      {'name': 'Premier\nLeague',   'url': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRF5KCUqlvRtIE0NfbHWh_Bn1ngVGZ1ntD85w&s'},
    ];

    return Container(
      width: double.infinity,
      color: const Color(0xFF050D1A),
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text(
                'ESPN',
                style: TextStyle(
                  fontFamily: 'AlumniSansSC',
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                  color: Colors.yellow,
                ),
              ),
              Text(' en ', style: Theme.of(context).textTheme.bodyMedium),
              const Text(
                'Disney+',
                style: TextStyle(
                  fontFamily: 'AlumniSansSC',
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.white30),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Text(
                  'Plan Premium',
                  style: TextStyle(
                    fontFamily: 'RobotoCondensed',
                    fontSize: 11,
                    color: Colors.white70,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            'Toda la cobertura del mundial las 24 horas: los mejores partidos con tus relatores favoritos y los eventos en vivo que te apasionan están en el plan Premium de Disney+',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () => Navigator.pushNamed(context, '/plans'),
            child: const Text('SUSCRIBIRME AHORA'),
          ),
          const SizedBox(height: 24),
          SizedBox(
            height: 100,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: sports.length,
              itemBuilder: (context, i) {
                final sport = sports[i];
                return Container(
                  width: 130,
                  margin: const EdgeInsets.only(right: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: const Color(0xFF1A2333),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Stack(
                      children: [
                        Positioned.fill(
                          child: CachedNetworkImage(
                            imageUrl: sport['url']!,
                            fit: BoxFit.cover,
                            color: Colors.black.withOpacity(0.55),
                            colorBlendMode: BlendMode.darken,
                            errorWidget: (_, __, ___) => const SizedBox(),
                          ),
                        ),
                        Center(
                          child: Text(
                            sport['name']!,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontFamily: 'AlumniSansSC',
                              fontSize: 13,
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTop10Section(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Text(
            'Top 10 Hoy',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 220,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 24),
            itemCount: top10Items.length,
            itemBuilder: (context, i) => Top10Card(
              item: top10Items[i],
              rank: top10Items[i]['rank'] as int,
            ),
          ),
        ),
      ],
    );
  }

  // ── RECIÉN AGREGADOS — título con AlumniSansSC ────────
  Widget _buildRecentlyAdded(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Text(
            'Recién agregados',
            style: const TextStyle(          // ← AlumniSansSC
              fontFamily: 'AlumniSansSC',
              fontSize: 28,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 140,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 24),
            itemCount: recentItems.length,
            itemBuilder: (context, i) {
              final item = recentItems[i];
              return Container(
                width: 220,
                margin: const EdgeInsets.only(right: 12),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: CachedNetworkImage(
                    imageUrl: item['imageUrl']!,
                    fit: BoxFit.cover,
                    placeholder: (_, __) =>
                        Container(color: const Color(0xFF1A2333)),
                    errorWidget: (_, __, ___) => Container(
                      color: const Color(0xFF1A2333),
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.all(8),
                          child: Text(
                            item['title']!,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontFamily: 'RobotoCondensed',
                              fontSize: 12,
                              color: Colors.white70,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // ── PLANES — título con Michroma, subtítulo con AlumniSansSC ──
  Widget _buildPlansSection(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 700;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          const Text(                        // ← Michroma
            '¿Qué plan vas a elegir?',
            style: TextStyle(
              fontFamily: 'Michroma',
              fontSize: 32,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          const Text(                        // ← AlumniSansSC
            'Podrás modificarlo o cancelarlo cuando quieras.',
            style: TextStyle(
              fontFamily: 'AlumniSansSC',
              fontSize: 18,
              color: Colors.white60,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          isWide
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: _planCard(context, isPremium: true,  price: 'PEN 68,90/mes',  annualPrice: 'PEN 577,90/año')),
                    const SizedBox(width: 16),
                    Expanded(child: _planCard(context, isPremium: false, price: 'PEN 49,90/mes',  annualPrice: 'PEN 418,90/año')),
                  ],
                )
              : Column(children: [
                  _planCard(context, isPremium: true,  price: 'PEN 68,90/mes',  annualPrice: 'PEN 577,90/año'),
                  const SizedBox(height: 16),
                  _planCard(context, isPremium: false, price: 'PEN 49,90/mes',  annualPrice: 'PEN 418,90/año'),
                ]),
          const SizedBox(height: 24),
          _buildComparisonList(context),
        ],
      ),
    );
  }

  Widget _planCard(BuildContext context, {
    required bool isPremium,
    required String price,
    required String annualPrice,
  }) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: isPremium
            ? const BorderSide(color: Color(0xFF00D4FF), width: 2)
            : BorderSide.none,
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            if (isPremium) ...[
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'Más popular',
                  style: TextStyle(
                    fontFamily: 'RobotoCondensed',
                    fontSize: 11,
                    color: Colors.black,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(height: 10),
            ] else
              const SizedBox(height: 30),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
              decoration: BoxDecoration(
                color: isPremium ? const Color(0xFF00D4FF) : const Color(0xFF1A7A7A),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                isPremium ? 'PREMIUM' : 'ESTÁNDAR',
                style: TextStyle(
                  fontFamily: 'AlumniSansSC',
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: isPremium ? Colors.black : Colors.white,
                ),
              ),
            ),
            const SizedBox(height: 14),
            Text(                            // ← Michroma para precios
              '$price (final)*',
              style: const TextStyle(
                fontFamily: 'Michroma',
                fontSize: 14,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              '$annualPrice (final)**',
              style: const TextStyle(
                fontFamily: 'RobotoCondensed',
                fontSize: 12,
                color: Colors.white60,
                decoration: TextDecoration.underline,
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: isPremium
                  ? ElevatedButton(
                      onPressed: () {},
                      child: const Text('ELEGIR PREMIUM'),
                    )
                  : OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Colors.white38),
                        foregroundColor: Colors.white,
                      ),
                      child: const Text('ELEGIR ESTÁNDAR'),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildComparisonList(BuildContext context) {
    final List<Map<String, dynamic>> features = [
      {'feature': 'ESPN, torneos y +500 eventos/mes',                   'premium': true,  'standard': false},
      {'feature': 'Disney, Pixar, Marvel, Star Wars, Nat Geo, Hulu',    'premium': true,  'standard': true},
      {'feature': 'Calidad 4K UHD/HDR y Dolby Atmos',                  'premium': true,  'standard': false},
      {'feature': 'Dispositivos simultáneos',                           'premium': '4',   'standard': '2'},
      {'feature': 'Descargas sin conexión',                             'premium': true,  'standard': true},
    ];

    return Card(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                const Expanded(child: SizedBox()),
                SizedBox(
                  width: 120,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: const [
                      Text('Premium',  style: TextStyle(fontFamily: 'AlumniSansSC', fontSize: 13, color: Color(0xFF00D4FF))),
                      Text('Estándar', style: TextStyle(fontFamily: 'AlumniSansSC', fontSize: 13, color: Colors.white60)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1, color: Colors.white12),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: features.length,
            separatorBuilder: (_, __) => const Divider(height: 1, color: Colors.white12),
            itemBuilder: (context, i) {
              final item = features[i];
              return ListTile(
                dense: true,
                title: Text(
                  item['feature'],
                  style: const TextStyle(
                    fontFamily: 'RobotoCondensed',
                    fontSize: 13,
                    color: Colors.white70,
                  ),
                ),
                trailing: SizedBox(
                  width: 120,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _featureValue(item['premium']),
                      _featureValue(item['standard']),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _featureValue(dynamic value) {
    if (value is bool) {
      return Icon(
        value ? Icons.check : Icons.remove,
        color: value ? const Color(0xFF00D4FF) : Colors.white30,
        size: 20,
      );
    }
    return Text(
      value.toString(),
      style: const TextStyle(
        fontFamily: 'AlumniSansSC',
        fontSize: 16,
        color: Colors.white,
      ),
    );
  }

  Widget _buildFaqSection(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          Text(
            'Preguntas frecuentes',
            style: Theme.of(context).textTheme.headlineLarge,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: faqs.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (context, i) {
              return Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF1A2333),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: ExpansionTile(
                  title: Text(
                    faqs[i]['question']!,
                    style: const TextStyle(
                      fontFamily: 'RobotoCondensed',
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ),
                  iconColor: Colors.white,
                  collapsedIconColor: Colors.white60,
                  tilePadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                  childrenPadding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        faqs[i]['answer']!,
                        style: const TextStyle(
                          fontFamily: 'RobotoCondensed',
                          fontSize: 14,
                          color: Colors.white70,
                          height: 1.6,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildFooter(BuildContext context) {
  final footerLinks = {
    'Más información': ['Términos de uso', 'Política de privacidad', 'Publicidad personalizada', 'Acuerdo de Suscripción'],
    'Ayuda':           ['Centro de ayuda', 'Dispositivos compatibles', 'Acerca de Disney+'],
    'Marcas':          ['Disney', 'Pixar', 'Marvel', 'Star Wars', 'National Geographic', 'ESPN', 'Hulu'],
    'Colecciones':     ['Todas las colecciones', 'Acción y aventura', 'Comedias', 'Documental', 'Drama'],
  };

  return Container(
    color: const Color(0xFF050D1A),
    padding: const EdgeInsets.all(32),
    child: Column(
      children: [
        // Wrap se adapta solo: 4 columnas en wide, apila en mobile
        Wrap(
          spacing: 24,
          runSpacing: 24,
          children: footerLinks.entries.map((e) {
            return SizedBox(
              width: 160,
              child: _buildFooterColumn(context, e.key, e.value),
            );
          }).toList(),
        ),
        const SizedBox(height: 24),
        const Divider(color: Colors.white12),
        const SizedBox(height: 16),
        // Logo local en lugar del texto
        Image.asset(
          'assets/images/disneyplus_logo.webp',
          height: 40,
          errorBuilder: (_, __, ___) => const Text(
            'Disney+',
            style: TextStyle(
              fontFamily: 'AlumniSansSC',
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
        ),
      ],
    ),
  );
}
  Widget _buildFooterColumn(BuildContext context, String title, List<String> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontFamily: 'RobotoCondensed',
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 10),
        ...items.map(
          (item) => InkWell(
            onTap: () {},
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Text(
                item,
                style: const TextStyle(
                  fontFamily: 'RobotoCondensed',
                  fontSize: 12,
                  color: Colors.white54,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
      ],
    );
  }
}