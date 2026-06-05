import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PlansScreen extends StatelessWidget {
  const PlansScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Elige tu plan'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Text(
              '¿Qué plan vas a elegir?',
              style: Theme.of(context).textTheme.headlineLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'Podrás modificarlo o cancelarlo cuando quieras.',
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            LayoutBuilder(
              builder: (context, constraints) {
                if (constraints.maxWidth > 600) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: _buildPremiumCard(context)),
                      const SizedBox(width: 16),
                      Expanded(child: _buildStandardCard(context)),
                    ],
                  );
                }
                return Column(children: [
                  _buildPremiumCard(context),
                  const SizedBox(height: 16),
                  _buildStandardCard(context),
                ]);
              },
            ),
            const SizedBox(height: 32),
            // Comparación como ListView con ListTile
            Text('Comparación de planes',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 16),
            _buildComparisonList(context),
          ],
        ),
      ),
    );
  }

  Widget _buildPremiumCard(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: Color(0xFF00D4FF), width: 2),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text('Más popular',
                style: GoogleFonts.roboto(fontSize: 12, color: Colors.black, fontWeight: FontWeight.w600),
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 10),
              decoration: BoxDecoration(
                color: const Color(0xFF00D4FF),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text('PREMIUM',
                style: GoogleFonts.oswald(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.black),
              ),
            ),
            const SizedBox(height: 16),
            // Playfair Display para precio (Tipo 3)
            Text('PEN 68,90/mes (final)*',
              style: GoogleFonts.playfairDisplay(fontSize: 16, color: Colors.white),
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: () {},
              child: Text('PEN 577,90/año (final)**',
                style: GoogleFonts.roboto(fontSize: 13, color: Colors.white70, decoration: TextDecoration.underline),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 44)),
              child: const Text('ELEGIR PREMIUM'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStandardCard(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 36), // espacio equivalente al badge
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 10),
              decoration: BoxDecoration(
                color: const Color(0xFF1A7A7A),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text('ESTÁNDAR',
                style: GoogleFonts.oswald(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.white),
              ),
            ),
            const SizedBox(height: 16),
            Text('PEN 49,90/mes (final)*',
              style: GoogleFonts.playfairDisplay(fontSize: 16, color: Colors.white),
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: () {},
              child: Text('PEN 418,90/año (final)**',
                style: GoogleFonts.roboto(fontSize: 13, color: Colors.white70, decoration: TextDecoration.underline),
              ),
            ),
            const SizedBox(height: 16),
            OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(double.infinity, 44),
                side: const BorderSide(color: Colors.white38),
              ),
              child: const Text('ELEGIR ESTÁNDAR'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildComparisonList(BuildContext context) {
    // Datos como Lista de Mapas
    final List<Map<String, dynamic>> features = [
      {
        'feature': 'ESPN, torneos y +500 eventos/mes',
        'premium': true,
        'standard': false,
      },
      {
        'feature': 'Disney, Pixar, Marvel, Star Wars, Nat Geo, Hulu',
        'premium': true,
        'standard': true,
      },
      {
        'feature': 'Calidad 4K UHD/HDR y Dolby Atmos',
        'premium': true,
        'standard': false,
      },
      {
        'feature': 'Dispositivos simultáneos',
        'premium': '4',
        'standard': '2',
      },
      {
        'feature': 'Descargas sin conexión',
        'premium': true,
        'standard': true,
      },
    ];

    return Card(
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: features.length,
        separatorBuilder: (_, __) => const Divider(height: 1, color: Colors.white12),
        itemBuilder: (context, index) {
          final item = features[index];
          return ListTile(
            title: Text(item['feature'],
              style: GoogleFonts.roboto(fontSize: 13, color: Colors.white70),
            ),
            trailing: SizedBox(
              width: 120,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildFeatureValue(item['premium']),
                  _buildFeatureValue(item['standard']),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildFeatureValue(dynamic value) {
    if (value is bool) {
      return Icon(
        value ? Icons.check : Icons.remove,
        color: value ? const Color(0xFF00D4FF) : Colors.white30,
        size: 20,
      );
    }
    return Text(value.toString(),
      style: GoogleFonts.oswald(fontSize: 16, color: Colors.white),
    );
  }
}