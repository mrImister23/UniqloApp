import 'package:material_ui/material_ui.dart';

class Product {
  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.color,
    required this.description,
    this.isNew = false,
  });

  final int id;
  final String name;
  final String category;
  final double price;
  final Color color;
  final String description;
  final bool isNew;
}

const List<String> categories = [
  'All',
  'T-Shirts',
  'Polo',
  'Shirts',
  'Sweatshirts',
];

const List<Product> products = [
  Product(
    id: 1,
    name: 'Supima Cotton Crew Neck T-Shirt',
    category: 'T-Shirts',
    price: 390,
    color: Color(0xFFF5F5F5),
    description: 'Soft premium cotton T-shirt with a clean crew neck. Easy to wear every day.',
    isNew: true,
  ),
  Product(
    id: 2,
    name: 'Dry Color V-Neck T-Shirt',
    category: 'T-Shirts',
    price: 290,
    color: Color(0xFF1E3A5F),
    description: 'Quick-drying fabric that keeps you cool and comfortable all day.',
  ),
  Product(
    id: 3,
    name: 'Oversized Graphic T-Shirt',
    category: 'T-Shirts',
    price: 490,
    color: Color(0xFF2E2E2E),
    description: 'Relaxed oversized fit with a printed graphic on the front.',
    isNew: true,
  ),
  Product(
    id: 4,
    name: 'Dry Pique Polo Shirt',
    category: 'Polo',
    price: 790,
    color: Color(0xFF3B7A57),
    description: 'Breathable pique polo shirt, smart enough for work and weekends.',
  ),
  Product(
    id: 5,
    name: 'Airism Cotton Polo Shirt',
    category: 'Polo',
    price: 990,
    color: Color(0xFFB22222),
    description: 'Smooth inner layer with a cotton look on the outside.',
  ),
  Product(
    id: 6,
    name: 'Oxford Slim Fit Shirt',
    category: 'Shirts',
    price: 990,
    color: Color(0xFF87AFCF),
    description: 'Classic oxford cloth shirt with a slim, modern fit.',
  ),
  Product(
    id: 7,
    name: 'Linen Blend Long Sleeve Shirt',
    category: 'Shirts',
    price: 1290,
    color: Color(0xFFE8DCC4),
    description: 'Light linen blend that feels fresh in hot weather.',
    isNew: true,
  ),
  Product(
    id: 8,
    name: 'Flannel Check Shirt',
    category: 'Shirts',
    price: 1190,
    color: Color(0xFF8B3A3A),
    description: 'Warm brushed flannel with a timeless check pattern.',
  ),
  Product(
    id: 9,
    name: 'Sweat Pullover Hoodie',
    category: 'Sweatshirts',
    price: 1490,
    color: Color(0xFF6E6E6E),
    description: 'Cozy pullover hoodie with a soft brushed interior.',
  ),
  Product(
    id: 10,
    name: 'Crew Neck Sweatshirt',
    category: 'Sweatshirts',
    price: 990,
    color: Color(0xFF4B3F72),
    description: 'Simple crew neck sweatshirt made for layering.',
  ),
];
