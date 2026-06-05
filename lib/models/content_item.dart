class ContentItem {
  final String title;
  final String imageUrl;
  final String genres;
  final String year;
  final String rating;
  final bool isLocal;

  const ContentItem({
    required this.title,
    required this.imageUrl,
    required this.genres,
    required this.year,
    required this.rating,
    this.isLocal = false,
  });
}

// Datos del Top 10 (imágenes de red)
final List<Map<String, dynamic>> top10Items = [
  {
    'rank': 1,
    'title': 'Hoppers: Operación Castor',
    'imageUrl': 'https://m.media-amazon.com/images/M/MV5BYzkwZDY0MTAtOGMyMi00MjMyLWEzMjktNjE3MTY2M2JkMDhlXkEyXkFqcGc@._V1_FMjpg_UX1000_.jpg',
    'genres': 'Acción, Comedia, Animación',
    'year': '2026',
    'rating': '7+',
  },
  {
    'rank': 2,
    'title': 'The Punisher: La Última Muerte',
    'imageUrl': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSsPj_FkoQoJPAUc_VHp7GFvHr0sGLCFuRFaQ&s',
    'genres': 'Superhéroes, Acción, Suspenso',
    'year': '2026',
    'rating': '18+',
  },
  {
    'rank': 3,
    'title': 'Send Help',
    'imageUrl': 'https://m.media-amazon.com/images/M/MV5BOTgxOWY5NTMtYjdiNi00NTIyLTkwMTQtMWNjM2IzYTU0ODgyXkEyXkFqcGc@._V1_.jpg',
    'genres': 'Comedia, Terror, Supervivencia',
    'year': '2026',
    'rating': '16+',
  },
  {
    'rank': 4,
    'title': 'The Mandalorian and Grogu',
    'imageUrl': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQZR14HkGZ6_30LtkR1KDCfMp0L3zwRxeWDOw&s',
    'genres': 'Acción, Ciencia ficción',
    'year': '2026',
    'rating': '14+',
  },
  {
    'rank': 5,
    'title': 'Toy Story 4',
   'imageUrl': 'https://static.wikia.nocookie.net/doblaje/images/9/9c/Toy_Story_4_Mexican_poster.jpg/revision/latest/thumbnail/width/360/height/360?cb=20211019194314&path-prefix=es',
    'genres': 'Acción, Comedia, Animación',
    'year': '2019',
    'rating': '0+',
  },
  {
    'rank': 6,
    'title': 'Corona Perfecta',
   'imageUrl': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQpTtRMcwSB6emax7YLDw0KLpkt36SyiUyhcA&s',
    'genres': 'Drama, Romance',
    'year': '2026',
    'rating': '14+',
  },
  {
    'rank': 7,
    'title': 'Naruto',
   'imageUrl': 'https://m.media-amazon.com/images/M/MV5BNTk3MDA1ZjAtNTRhYS00YzNiLTgwOGEtYWRmYTQ3NjA0NTAwXkEyXkFqcGc@._V1_FMjpg_UX1000_.jpg',
    'genres': 'Acción, Aventura, Animación',
    'year': '2014',
    'rating': '7+',
  },
  {
    'rank': 8,
    'title': 'Zootopia',
    'imageUrl': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT7krZn-cJ4llo8_D4-_S3EHGtrGZ4b-ITVnQ&s',
    'genres': 'Comedia, Animación, Aventura',
    'year': '2026',
    'rating': '7+',
  },
  {
    'rank': 9,
    'title': 'Pokemón',
    'imageUrl': 'https://i.blogs.es/82d7ef/pokemon/1366_2000.jpeg',
    'genres': 'Aventura, Animación, Fantasía',
    'year': '2010',
    'rating': '7+',
  },
  {
    'rank': 10,
    'title': 'Digimom',
    'imageUrl': 'https://m.media-amazon.com/images/I/81DOXNPljxL._AC_UF894,1000_QL80_.jpg',
    'genres': 'Fantasía, Animación, Aventura',
    'year': '2008',
    'rating': '7+',
  },

];

// Marcas (imágenes locales en assets)
const String brandsImage =
    'assets/images/brands_banner.webp'; // Asegúrate de tener esta imagen en tu carpeta assets/images
// FAQs como Lista de Mapas
final List<Map<String, String>> faqs = [
  {
    'question': '¿Qué incluye Disney+?',
    'answer': 'Disney+ incluye acceso ilimitado a series y películas de Disney, Pixar, Marvel, Star Wars, National Geographic y Hulu. Con el plan Premium también accedes a ESPN en vivo.',
  },
  {
    'question': '¿Cómo puedo pagar?',
    'answer': 'Puedes pagar con tarjeta de crédito/débito, PayPal u otros métodos disponibles en tu región. El cobro es mensual o anual según el plan elegido.',
  },
  {
    'question': '¿Dónde puedo ver Disney+?',
    'answer': 'Puedes ver Disney+ en televisores inteligentes, computadoras, tablets, smartphones y consolas de videojuegos. Descarga la app desde tu tienda de aplicaciones.',
  },
  {
    'question': '¿Puedo cancelar mi suscripción?',
    'answer': 'Sí, puedes cancelar o modificar tu plan en cualquier momento desde los ajustes de tu cuenta. No hay penalizaciones por cancelación.',
  },
  {
    'question': '¿Cuántos dispositivos puedo usar simultáneamente?',
    'answer': 'Con el plan Premium puedes usar hasta 4 dispositivos en simultáneo. Con el plan Estándar, hasta 2 dispositivos.',
  },
];


// Recién agregados
final List<Map<String, String>> recentItems = [
  {
    'title': 'Hoppers: Operación Castor',
    'imageUrl': 'data:image/jpeg;base64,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',
  },
  {
    'title': 'La Corona Perfecta',
    'imageUrl': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQpTtRMcwSB6emax7YLDw0KLpkt36SyiUyhcA&s',
  },
  {
    'title': 'Impuros',
    'imageUrl': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS5kQ3ZItSwWhVHiMXpBX2U416eD6HkRXoRvw&s',
  },
  {
    'title': 'Los Testamentos',
    'imageUrl': 'https://m.media-amazon.com/images/M/MV5BMjZhODhiYmEtNTg0ZS00Mjc0LTk0NTYtMGEwMGFlNjFkZGM0XkEyXkFqcGc@._V1_QL75_UX190_CR0,0,190,281_.jpg',
  },
  {
    'title': 'Outlander',
    'imageUrl': 'https://m.media-amazon.com/images/M/MV5BMTc4M2JmYmEtMjJhOC00MmRlLThhZDEtMWRhZTZiNTI0ZDZhXkEyXkFqcGc@._V1_.jpg',
  },
];