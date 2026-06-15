# TuskMaster

App de registro de cuentas con diseño Cupertino (iOS) y modelo de datos JSON para encuestas temáticas. Prototipo construido con Flutter.

## Stack

| Capa | Tecnología |
|------|-----------|
| Framework | Flutter 3.x / Dart 3.x |
| UI | Cupertino (iOS-style) |
| Diseño | Material 3 con paleta teal oscuro |
| CI/CD | GitHub Actions (pendiente configurar) |

## Funcionalidades

- Pantalla de registro "Crear Cuenta" con campo de nombre
- Diseño Cupertino (CupertinoPageScaffold, CupertinoNavigationBar, CupertinoTextField)
- Modelo `Tusk` con serialización JSON: preguntas, opciones, datos de gráfico (chart datum)
- Paleta de marca: primario #22577E, secundario #5584AC, fondo #F6F2D4
- Gradiente acento teal → verde (#40E6D8 → #4EE9AF)
- Pruebas unitarias de serialización (Tusk, Question, ChartDatum)

## Estructura

```
lib/
├── main.dart               # Entry point + MaterialApp
├── constants.dart          # Colores, gradientes, estilos
├── homepage.dart           # Pantalla de registro
└── models/
    └── tusk.dart           # Modelos Tusk, Question, ChartDatum
```

## Inicio rápido

```bash
flutter pub get
flutter run
```

## Pruebas

```bash
flutter test
```

## Notas

- Prototipo en etapa temprana — solo una pantalla con un campo de texto
- UI en español ("Crear Cuenta", "Nombre")
- Sin gestor de estado, sin backend, sin navegación
- Asset de logo referenciado pero no incluido (`lib/assets/sonoro_logo2.png`)
