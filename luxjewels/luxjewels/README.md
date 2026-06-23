# 💍 LuxJewels — App de Joyería en Flutter

Proyecto del taller de **Programación para Dispositivos Móviles** (UPB).
Tienda #15 — **LuxJewels** (Joyería y accesorios de moda) — Color dorado `#F9A825`.

## 🚀 Cómo correr el proyecto

```bash
# 1. Entra a la carpeta del proyecto
cd luxjewels

# 2. Instala las dependencias
flutter pub get

# 3. Corre la app (con un emulador/dispositivo conectado)
flutter run
```

> Si es la primera vez que usas Flutter, verifica que todo esté bien instalado con:
> `flutter doctor`

## 🔑 Credenciales de demo (Login)

```
Correo:      usuario@demo.com
Contraseña:  123456
```

## 📁 Estructura

```
lib/
├── main.dart
├── config/
│   ├── router.dart       → Go_Router con todas las rutas
│   └── theme.dart         → ThemeData dorado de LuxJewels
├── models/
│   ├── product.dart
│   └── cart_item.dart
├── data/
│   └── products_data.dart → 12 joyas (anillos, collares, aretes, pulseras, relojes)
├── providers/
│   └── cart_provider.dart → Estado del carrito (ChangeNotifier)
├── widgets/
│   ├── product_card.dart
│   └── banner_carousel.dart
└── screens/
    ├── login_screen.dart
    ├── home_screen.dart
    ├── product_detail_screen.dart
    ├── cart_screen.dart
    └── profile_screen.dart
```

## ✅ Qué ya está implementado (Clase 1 + Clase 2)

- [x] Login con validación de formulario y credenciales demo
- [x] Home con grid de productos, búsqueda en tiempo real y chips de categoría
- [x] Carrusel de banners (PageView + indicadores animados)
- [x] Detalle de producto con animación Hero y selector de cantidad
- [x] Carrito de compras con Provider (agregar/quitar/eliminar/limpiar)
- [x] Swipe para eliminar (`Dismissible`) con "Deshacer" en Snackbar
- [x] Diálogo de confirmación al finalizar compra
- [x] RefreshIndicator en el Home
- [x] Pantalla de perfil con Switches y cerrar sesión
- [x] Empty states (carrito vacío / sin resultados de búsqueda)
- [x] `errorBuilder` en todas las imágenes de red
- [x] Formato de precio consistente (`$49.900`)

## 🎯 Siguientes pasos sugeridos (retos extra del taller)

1. Debounce en la búsqueda (Timer de 500ms)
2. Persistencia del carrito con `SharedPreferences`
3. Modo oscuro funcional conectado al Switch del perfil
4. `AnimatedList` para la entrada de productos en el Home

## 📝 Nota sobre las imágenes

Los productos usan `picsum.photos` como placeholder (igual que el taller permite).
Si quieres imágenes reales de joyería, reemplaza las URLs en
`lib/data/products_data.dart` por fotos de Unsplash, por ejemplo:

```
https://images.unsplash.com/photo-XXXXXXX?w=400
```

Búscalas en https://unsplash.com con palabras como "gold ring", "necklace", "earrings", "bracelet", "watch".
