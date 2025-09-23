import 'package:app_lanchonet/models/category_model.dart';
import 'package:app_lanchonet/models/product_model.dart';

final List<Category> mockCategories = [
  Category(
    name: 'Pizzas',
    products: [
      Product(
        id: 'p8',
        name: 'Pizza Calabresa',
        description: 'Molho de tomate, mussarela, calabresa e cebola.',
        price: 45.00,
        imageUrl: 'https://receitatodahora.com.br/wp-content/uploads/2023/10/pizza-caseira-20-10-1200x900.jpg',
      ),
      Product(
        id: 'p9',
        name: 'Pizza Margherita',
        description: 'Molho de tomate, mussarela, manjericão e azeite.',
        price: 40.00,
        imageUrl: 'https://static.wixstatic.com/media/bd705b_0d267ffe0ff8401ca6aa0a4f296f98c9~mv2.jpg/v1/fill/w_1000,h_673,al_c,q_85,usm_0.66_1.00_0.01/bd705b_0d267ffe0ff8401ca6aa0a4f296f98c9~mv2.jpg',
      ),
      Product(
        id: 'p10',
        name: 'Pizza Frango com Catupiry',
        description: 'Molho de tomate, mussarela, frango desfiado e catupiry.',
        price: 50.00,
        imageUrl: 'https://www.sabornamesa.com.br/media/k2/items/cache/ada34cd2101afafaba465aad112ee3c1_XL.jpg',
      ),
    ],
  ),
  Category(
    name: 'Hambúrgueres',
    products: [

      Product(
        id: 'p1',
        name: 'X-Burger Clássico',
        description: 'Pão, hambúrguer de 150g, queijo, alface e tomate.',
        price: 25.50,
        imageUrl:
            'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?ixlib=rb-4.0.3&q=85&fm=jpg&crop=entropy&cs=srgb&w=600',
      ),
      Product(
        id: 'p2',
        name: 'X-Bacon Especial',
        description:
            'Pão, hambúrguer de 180g, queijo, bacon crocante e molho especial.',
        price: 30.00,
        imageUrl:
            'https://images.unsplash.com/photo-1553979459-d2229ba7433b?ixlib=rb-4.0.3&q=85&fm=jpg&crop=entropy&cs=srgb&w=600',
      ),
      Product(
        id: 'p3',
        name: 'Burger Vegetariano',
        description:
            'Pão integral, hambúrguer de grão de bico, queijo, alface e tomate.',
        price: 28.00,
        imageUrl:
            'https://images.unsplash.com/photo-1525059696034-4967a8e1dca2?ixlib=rb-4.0.3&q=85&fm=jpg&crop=entropy&cs=srgb&w=600',
      ),
    ],
  ),
  Category(
    name: 'Acompanhamentos',
    products: [
      Product(
        id: 'p4',
        name: 'Batata Frita',
        description: 'Porção generosa de batatas fritas crocantes.',
        price: 15.00,
        imageUrl:
            'https://gastronomiacarioca.zonasul.com.br/wp-content/uploads/2023/05/batata_frita_destaque_ilustrativo_zona_sul.jpg',
      ),
      Product(
        id: 'p5',
        name: 'Anéis de Cebola',
        description: 'Anéis de cebola empanados e fritos.',
        price: 18.00,
        imageUrl:
            'https://www.comidaereceitas.com.br/wp-content/uploads/2016/07/Aneis-de-cebola-na-cerveja-freepik-780x519.jpg',
      ),
    ],
  ),
  Category(
    name: 'Bebidas',
    products: [
      Product(
        id: 'p6',
        name: 'Refrigerante Lata',
        description: 'Coca-Cola, Guaraná ou Fanta.',
        price: 6.00,
        imageUrl:
            'https://wx.mlcdn.com.br/ponzi/production/portaldalu/43225.jpg?ims=fit-in/960x',
      ),
      Product(
        id: 'p7',
        name: 'Suco Natural',
        description: 'Laranja, Abacaxi ou Morango (500ml).',
        price: 9.00,
        imageUrl:
            'https://images.unsplash.com/photo-1600271886742-f049cd451bba?ixlib=rb-4.0.3&q=85&fm=jpg&crop=entropy&cs=srgb&w=600',
      ),
    ],
  ),
];
