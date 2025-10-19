import 'package:flutter/material.dart';

void main() {
  runApp(const CoffeeHouseApp());
}

class CoffeeHouseApp extends StatelessWidget {
  const CoffeeHouseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Coffee House',
      home: TopLevelScreen(),
    );
  }
}

// Класс для блюд
class Food {
  final String name;
  final String description;
  final String imageUrl;

  Food(this.name, this.description, this.imageUrl);
}

// Класс для кофеен
class Shop {
  final String name;
  final String address;
  final String hours;
  final String imageUrl;

  Shop(this.name, this.address, this.hours, this.imageUrl);
}


final List<Food> foods = [
  Food(
    'Сэндвич',
    'Блюдо из хлеба с различными начинками, такими как мясо, сыр и овощи',
    'https://www.foodandwine.com/thmb/gv06VNqj1uUJHGlw5e7IULwUmr8=/1500x0/filters:no_upscale():max_bytes(150000):strip_icc()/2012-r-xl-vegetable-sandwich-with-dill-sauce-2000-0984c1b513ae4af396aee039afa5e38c.jpg',
  ),
  Food(
    'Торт',
    'Сладкое кондитерское изделие, часто с кремом и фруктами',
    'https://media-cldnry.s-nbcnews.com/image/upload/newscms/2023_45/2039082/angel-food-cake-mc-2x1-231109.jpg',
  ),
];

final List<Shop> shops = [
  Shop(
    'FrechNewCoffee',
    'Адрес: ул. Ленина, 10',
    'Время работы: 9:00 - 21:00',
    'https://t3.ftcdn.net/jpg/08/75/62/58/360_F_875625853_PLkex0x3AeCa56GqgqCTzIFbLGKK46bj.jpg',
  ),
  Shop(
    'DOLLOP',
    'Адрес: пр. Мира, 5',
    'Время работы: 8:00 - 22:00',
    'https://moss-design.com/wp-content/uploads/2023/10/dollop-coffee-co.jpeg',
  ),
  Shop(
    'coffee house',
    'Адрес: ул. Пушкина, 15',
    'Время работы: 10:00 - 20:00',
    'https://media.istockphoto.com/id/1218963825/photo/lovely-little-independent-coffee-shop.jpg?s=612x612&w=0&k=20&c=NQRhAv5RoxextkRUFr_0ZdcVXNrwPIHYo670R9PeYYc=',
  ),
];

// Экран верхнего уровня
class TopLevelScreen extends StatelessWidget {
  const TopLevelScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Coffee House')),
      body: ListView(
        children: [
          ListTile(
            title: const Text('Еда'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const FoodScreen()),
              );
            },
          ),
          ListTile(
            title: const Text('Кофейни'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ShopsScreen()),
              );
            },
          ),
        ],
      ),
    );
  }
}

// Экран списка еды
class FoodScreen extends StatelessWidget {
  const FoodScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Еда')),
      body: ListView.builder(
        itemCount: foods.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(foods[index].name),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailScreen(
                    title: foods[index].name,
                    description: foods[index].description,
                    imageUrl: foods[index].imageUrl,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

// Экран списка кофеен
class ShopsScreen extends StatelessWidget {
  const ShopsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Кофейни')),
      body: ListView.builder(
        itemCount: shops.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(shops[index].name),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ShopDetailScreen(shop: shops[index]),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class DetailScreen extends StatelessWidget {
  final String title;
  final String description;
  final String imageUrl;

  const DetailScreen({
    super.key,
    required this.title,
    required this.description,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: SingleChildScrollView( 
        child: Column(
          children: [
            SizedBox(
              width: double.infinity, 
              height: 500, 
              child: Image.network(imageUrl, fit: BoxFit.cover), 
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(description),
            ),
          ],
        ),
      ),
    );
  }
}

// Экран деталей для кофейни
class ShopDetailScreen extends StatelessWidget {
  final Shop shop;

  const ShopDetailScreen({super.key, required this.shop});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(shop.name)),
      body: SingleChildScrollView( 
        child: Column(
          children: [
            SizedBox(
              width: double.infinity, 
              height: 500, 
              child: Image.network(shop.imageUrl, fit: BoxFit.cover), 
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text('Адрес: ${shop.address}'),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text('Время работы: ${shop.hours}'),
            ),
          ],
        ),
      ),
    );
  }
}