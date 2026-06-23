import '../models/product.dart';

/// Productos de LuxJewels 💍
/// Imágenes placeholder con picsum.photos (seed único por producto)
const List<Product> kProducts = [
  Product(
    id: '1',
    name: 'Anillo de Compromiso Oro 18k',
    description:
        'Anillo solitario en oro de 18 kilates con diamante central de talla brillante. '
        'Una pieza atemporal para el momento más especial.',
    price: 1899900,
    imageUrl: 'https://kamubajoyeria.co/wp-content/uploads/2025/06/ANILLO-2.1.jpg',
    category: 'Anillos',
    rating: 4.9,
    reviewCount: 87,
    isFeatured: true,
  ),
  Product(
    id: '2',
    name: 'Collar de Perlas Clásico',
    description:
        'Collar de perlas cultivadas con cierre en oro laminado. Elegancia clásica '
        'para cualquier ocasión, desde el día a día hasta eventos formales.',
    price: 459900,
    imageUrl: 'https://pepitalove.co/cdn/shop/files/COLLARGLORIA.jpg?v=1777488520',
    category: 'Collares',
    rating: 4.7,
    reviewCount: 132,
    isFeatured: true,
  ),
  Product(
    id: '3',
    name: 'Aretes de Diamante Solitario',
    description:
        'Aretes tipo botón con diamante solitario engastado en oro blanco de 18k. '
        'Brillo sutil y elegante, perfectos para uso diario.',
    price: 1299900,
    imageUrl: 'https://www.kellybellodesign.com.co/cdn/shop/files/Lab-GrownDiamondStuds.jpg?v=1730922073',
    category: 'Aretes',
    rating: 4.8,
    reviewCount: 64,
    isFeatured: true,
  ),
  Product(
    id: '4',
    name: 'Pulsera de Oro Trenzada',
    description:
        'Pulsera trenzada en oro amarillo de 14k con cierre de mosquetón reforzado. '
        'Diseño versátil que combina con cualquier estilo.',
    price: 689900,
    imageUrl: 'https://http2.mlstatic.com/D_NQ_NP_883174-MCO109388810188_042026-O.webp',
    category: 'Pulseras',
    rating: 4.6,
    reviewCount: 45,
  ),
  Product(
    id: '5',
    name: 'Reloj Dorado Clásico',
    description:
        'Reloj de pulsera con caja dorada y correa de malla metálica. Movimiento '
        'de cuarzo japonés y resistencia al agua de 3 ATM.',
    price: 749900,
    imageUrl: 'https://i.pinimg.com/736x/91/77/08/917708b319d412d9fa274196969ccb4d.jpg',
    category: 'Relojes',
    rating: 4.5,
    reviewCount: 98,
    isFeatured: true,
  ),
  Product(
    id: '6',
    name: 'Anillo Solitario Zafiro',
    description:
        'Anillo con zafiro azul natural rodeado de pequeños diamantes en halo, '
        'montado en oro blanco. Un toque de color real y sofisticado.',
    price: 1549900,
    imageUrl: 'https://i.pinimg.com/1200x/38/92/63/389263956a5e896fb5512b2ce040407b.jpg',
    category: 'Anillos',
    rating: 4.8,
    reviewCount: 39,
  ),
  Product(
    id: '7',
    name: 'Collar Choker Dorado',
    description:
        'Choker minimalista en oro laminado de 18k, ideal para looks modernos. '
        'Ajustable y muy cómodo para uso prolongado.',
    price: 329900,
    imageUrl: 'https://i.pinimg.com/1200x/4a/cf/ce/4acfceac5c29c8ecda4147d76c9fe6c8.jpg',
    category: 'Collares',
    rating: 4.4,
    reviewCount: 76,
  ),
  Product(
    id: '8',
    name: 'Aretes de Aro Dorados',
    description:
        'Aretes tipo aro en oro laminado, livianos y resistentes. Un básico '
        'imprescindible que nunca pasa de moda.',
    price: 199900,
    imageUrl: 'https://i.pinimg.com/736x/fe/1e/70/fe1e70917766c7e8c0fdb69e9551c123.jpg',
    category: 'Aretes',
    rating: 4.6,
    reviewCount: 154,
  ),
  Product(
    id: '9',
    name: 'Pulsera Charm Corazones',
    description:
        'Pulsera con dijes de corazones en oro rosado, perfecta para regalar '
        'o coleccionar nuevos charms con el tiempo.',
    price: 389900,
    imageUrl: 'https://i.pinimg.com/1200x/a5/e1/5a/a5e15a5aadeb072c5fdbed6157a79b15.jpg',
    category: 'Pulseras',
    rating: 4.5,
    reviewCount: 52,
  ),
  Product(
    id: '10',
    name: 'Reloj Minimalista Dorado',
    description:
        'Reloj de diseño minimalista con esfera dorada y correa de cuero genuino. '
        'Elegancia discreta para el día a día.',
    price: 599900,
    imageUrl: 'https://i.pinimg.com/1200x/f7/47/39/f747395916e0c8ac549c334d64eeb4c6.jpg',
    category: 'Relojes',
    rating: 4.7,
    reviewCount: 61,
  ),
  Product(
    id: '11',
    name: 'Anillo Eternidad',
    description:
        'Banda de eternidad con pequeños diamantes engastados alrededor en oro '
        'blanco de 14k. Simboliza un amor sin fin.',
    price: 899900,
    imageUrl: 'https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEhLxg4GsP3vzRz5eNAQH14YY0Vrlrz3N33ZqapGSR3hDQHS_eVELnkC2lMsKhyphenhyphenSnTDc_a8vg41LiHnslFr-ozorXG4y4kL-xhUcyUuIemc-biehNzzTNz811Sq8QjONywOhMPhOL4EgQpIR/w640-h557/image.png',
    category: 'Anillos',
    rating: 4.9,
    reviewCount: 28,
  ),
  Product(
    id: '12',
    name: 'Collar con Dije Inicial',
    description:
        'Collar personalizado con dije de inicial en oro de 18k. El regalo perfecto '
        'y personal para cualquier persona especial.',
    price: 279900,
    imageUrl: 'https://www.creushop.com/36187-large_default/inicial-brillo-creu.jpg',
    category: 'Collares',
    rating: 4.6,
    reviewCount: 211,
  ),
];

/// Categorías únicas de los productos (con "Todos" al inicio)
List<String> get kCategories =>
    ['Todos', ...{...kProducts.map((p) => p.category)}];
