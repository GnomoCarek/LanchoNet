# app_lanchonet

Um novo projeto Flutter.

## Estrutura do Projeto

```
.
├───android/              # Configurações e código nativo para Android
├───ios/                  # Configurações e código nativo para iOS
├───lib/                  # Código-fonte principal do aplicativo Flutter
│   ├───main.dart         # Ponto de entrada do aplicativo
│   ├───data/             # Dados mockados ou locais
│   │   └───mock_data.dart
│   ├───models/           # Definições de modelos de dados
│   │   ├───category_model.dart
│   │   └───product_model.dart
│   ├───providers/        # Gerenciamento de estado (ex: Provider, Riverpod)
│   │   ├───cart_provider.dart
│   │   └───order_provider.dart
│   ├───screens/          # Telas/páginas do aplicativo
│   │   ├───admin_screen.dart
│   │   ├───cart_screen.dart
│   │   ├───home_screen.dart
│   │   ├───login_screen.dart
│   │   ├───main_wrapper.dart
│   │   ├───menu_screen.dart
│   │   ├───order_confirmation_screen.dart
│   │   └───orders_screen.dart
│   ├───services/         # Serviços (ex: autenticação, APIs)
│   │   └───auth_service.dart
│   └───widgets/          # Widgets reutilizáveis
│       └───custom_app_bar.dart
├───assets/               # Ativos do aplicativo (imagens, fontes, etc.)
│   ├───icon.png
│   └───splash.png
├───test/                 # Testes unitários e de widget
│   └───widget_test.dart
├───pubspec.yaml          # Definições de dependências e metadados do projeto
├───README.md             # Este arquivo
└───...                   # Outros arquivos e diretórios gerados ou de configuração
```

## Primeiros Passos

Este projeto é um ponto de partida para uma aplicação Flutter.

Alguns recursos para você começar, se este for seu primeiro projeto Flutter:

- [Laboratório: Crie seu primeiro aplicativo Flutter](https://docs.flutter.dev/get-started/codelab)
- [Livro de Receitas: Exemplos úteis de Flutter](https://docs.flutter.dev/cookbook)

Para obter ajuda para começar o desenvolvimento Flutter, consulte a
[documentação online](https://docs.flutter.dev/), que oferece tutoriais,
exemplos, orientação sobre desenvolvimento móvel e uma referência completa da API.
