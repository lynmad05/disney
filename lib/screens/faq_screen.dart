import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/content_item.dart';

class FaqScreen extends StatelessWidget {
  const FaqScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Preguntas Frecuentes'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(24),
            child: Text(
              'Preguntas frecuentes',
              style: Theme.of(context).textTheme.headlineLarge,
              textAlign: TextAlign.center,
            ),
          ),
          // ListView con ListTile expandible
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: faqs.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final faq = faqs[index];
                return Card(
                  child: ExpansionTile(
                    title: Text(
                      faq['question']!,
                      style: GoogleFonts.roboto(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                    iconColor: Colors.white,
                    collapsedIconColor: Colors.white60,
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                        child: Text(
                          faq['answer']!,
                          style: GoogleFonts.roboto(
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
          ),
          // Footer con ListTile para links
          const Divider(color: Colors.white12),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Column(
              children: [
                _buildFooterTile(context, 'Términos de uso'),
                _buildFooterTile(context, 'Política de privacidad'),
                _buildFooterTile(context, 'Centro de ayuda'),
                _buildFooterTile(context, 'Acerca de Disney+'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFooterTile(BuildContext context, String title) {
    return ListTile(
      dense: true,
      title: Text(title,
        style: GoogleFonts.roboto(fontSize: 13, color: Colors.white54),
      ),
      trailing: const Icon(Icons.chevron_right, color: Colors.white30, size: 18),
      onTap: () {},
    );
  }
}