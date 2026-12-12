//Icons: Material Icons, built into Flutter (Apache 2.0 license)
// No outside imsges are used
import 'package:flutter/material.dart';
import '../models/product.dart';

const List<Product> productsData = [
  Product(
    id: 'prod_1',
    name: 'Wireless Headphones',
    description: 'Over-ear active noise-canceling headphones with 30-hour battery life.',
    price: 149.99,
    rating: 4.7,
    icon: Icons.headphones,
    color: Colors.indigo,
  ),
  Product(
    id: 'prod_2',
    name: 'Smart Watch',
    description: 'Fitness tracking, heart-rate monitor, and GPS in a water-resistant case.',
    price: 199.00,
    rating: 4.5,
    icon: Icons.watch,
    color: Colors.teal,
  ),
  Product(
    id: 'prod_3',
    name: 'Mechanical Keyboard',
    description: 'Compact tactile wireless keyboard with customizable RGB backlighting.',
    price: 119.50,
    rating: 4.8,
    icon: Icons.keyboard,
    color: Colors.deepPurple,
  ),
  Product(
    id: 'prod_4',
    name: 'Portable Charger',
    description: '20,000mAh fast-charging power bank with USB-C PD output.',
    price: 49.95,
    rating: 4.6,
    icon: Icons.battery_charging_full,
    color: Colors.green,
  ),
  Product(
    id: 'prod_5',
    name: 'Action Camera',
    description: '4K60 waterproof camera with optical image stabilization.',
    price: 279.00,
    rating: 4.4,
    icon: Icons.videocam,
    color: Colors.orange,
  ),
  Product(
    id: 'prod_6',
    name: 'Desk Lamp',
    description: 'Dimmable LED study lamp with adjustable color temperature.',
    price: 39.99,
    rating: 4.3,
    icon: Icons.lightbulb,
    color: Colors.amber,
  ),
];