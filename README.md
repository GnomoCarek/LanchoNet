# Pará-LanchoNet 🍔

Um cardápio digital para a lanchonete, desenvolvido em Flutter. Permite aos clientes visualizar os produtos, promoções e montar seu pedido no carrinho.

## Estrutura do Projeto

A estrutura foi simplificada para focar nas funcionalidades de cardápio:

```
.
├───lib/
│   ├───main.dart         # Ponto de entrada do aplicativo
│   ├───data/             # Dados mockados (produtos, categorias)
│   ├───models/           # Modelos de dados (Product, Category)
│   ├───providers/        # Gerenciamento de estado (Carrinho, Pedidos)
│   ├───screens/          # Telas do aplicativo (Início, Cardápio, Carrinho, etc.)
│   └───widgets/          # Widgets reutilizáveis (CustomAppBar)
├───assets/               # Imagens e fontes
└───pubspec.yaml          # Dependências e metadados do projeto
```

## Como Executar o Projeto

1. **Instale as dependências:**
   ```sh
   flutter pub get
   ```
2. **Execute o aplicativo:**
   ```sh
   flutter run
   ```