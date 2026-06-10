import 'package:flutter/material.dart';

class Product {
  final String name;
  final String category;
  final double price;
  final int rating;
  final String description;
  final String? imageAsset;
  final IconData icon;
  final Color background;

  const Product({
    required this.name,
    required this.category,
    required this.price,
    required this.rating,
    required this.description,
    this.imageAsset,
    required this.icon,
    required this.background,
  });
}

const List<Product> demoProducts = [
  Product(
    name: 'Nike Air Max 270',
    category: 'Shoes',
    
    price: 150,
    rating: 5,
    description:
                "The Nile Air Max 270 dilivers",
    imageAsset: 'assets/images/air1.png',
    background: Colors.white,
    icon: Icons.directions_run,
  ),
  Product(
    name: 'Adidas Uitraboost',
    category: 'Balls',
    price: 180,
    rating: 4,
    description:
        'Durable training ball for indoor and outdoor play, engineered with excellent bounce and control.',
    imageAsset: 'assets/images/air2.png',
    icon: Icons.sports_basketball,
    background: Colors.white,
  ),
  Product(
    name: 'Sport Wristband Pack',
    category: 'Accessories',
    price: 24,
    rating: 4,
    description:
        'Soft and breathable wristbands that keep sweat away and keep you focused on performance.',
    imageAsset: 'assets/images/air1.png',
    icon: Icons.fitness_center,
    background: Colors.white,
  ),
  Product(
    name: 'Elite Training Tee',
    category: 'Apparel',
    price: 39,
    rating: 5,
    description:
        'Moisture-wicking tee built for maximum comfort during high-intensity sessions.',
    imageAsset: 'assets/images/nike3.jpg',
    icon: Icons.checkroom,
    background: Colors.white,
  ),
  Product(
    name: 'Speed Soccer Cleats',
    category: 'Shoes',
    price: 139,
    rating: 5,
    description:
        'Agile cleats for precision, stability, and fast direction changes on the field.',
    imageAsset: 'assets/images/nike2.jpeg',
    icon: Icons.sports_soccer,
    background: Colors.white,
  ),
  
];
