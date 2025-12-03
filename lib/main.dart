import 'package:flutter/material.dart';

void main() {
  runApp(const UniqloApp());
}

class UniqloApp extends StatelessWidget {
  const UniqloApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: ProductPage());
  }
}

class Product {
  final String name;
  final String imageUrl;

  Product({required this.name, required this.imageUrl});
}

class ProductPage extends StatelessWidget {
  ProductPage({super.key});

  // 🔥 รูปสินค้าที่โหลดได้จริงจาก Unsplash
  final List<Product> products = [
    Product(
      name: "UNIQLO Oversized T-Shirt",
      imageUrl: "https://images.unsplash.com/photo-1523381294911-8d3cead13475",
    ),
    Product(
      name: "UNIQLO Women Pullover",
      imageUrl: "https://images.unsplash.com/photo-1490481651871-ab68de25d43d",
    ),
    Product(
      name: "Men Ultra Light Jacket",
      imageUrl: "https://images.unsplash.com/photo-1521572163474-6864f9cf17ab",
    ),
    Product(
      name: "Women Stretch Jeans",
      imageUrl: "https://images.unsplash.com/photo-1541099649105-f69ad21f3246",
    ),
    Product(
      name: "UNIQLO Shoulder Bag",
      imageUrl: "https://images.unsplash.com/photo-1526170375885-4d8ecf77b99f",
    ),
    Product(
      name: "Men Polo Shirt",
      imageUrl: "https://images.unsplash.com/photo-1583743814966-8936f5b7be1a",
    ),
    Product(
      name: "Women Bra Camisole",
      imageUrl: "https://images.unsplash.com/photo-1592878904946-b3cd8c8c4c6c",
    ),
    Product(
      name: "Men Jogger Pants",
      imageUrl: "https://images.unsplash.com/photo-1530845641149-72c898f94a92",
    ),
    Product(
      name: "Women Linen Jacket",
      imageUrl: "https://images.unsplash.com/photo-1544441893-675973e31985",
    ),
    Product(
      name: "UNIQLO Wide Fit Pants",
      imageUrl: "https://images.unsplash.com/photo-1583001804184-67bd3f98a89a",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        backgroundColor: Colors.red,
        title: const Text(
          "UNIQLO Products",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final item = products[index];

          return Column(
            children: [
              Image.network(
                item.imageUrl,
                height: 250,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
              Container(
                padding: const EdgeInsets.all(12),
                color: Colors.white,
                width: double.infinity,
                child: Text(
                  item.name,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 10),
            ],
          );
        },
      ),
    );
  }
}
