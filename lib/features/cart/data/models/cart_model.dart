import 'package:snapcalls_app/generated/assets.dart';

class CartModel {
  CartModel({
    required this.name,
    required this.price,
    this.brand,
    this.description,
    this.imageUrl,
    this.quantity = 1,
    this.isFavorite = false,
  });
  final String name;
  final double price;
  final String? brand;
  final String? description;
  final String? imageUrl;
  int quantity;
  bool isFavorite;
}

final List<CartModel> cartItems = [
  CartModel(
    name: 'الإطارات والعجلات',
    brand: 'الماركة',
    quantity: 0,
    price: 200,
    imageUrl: Assets.imagesTechnicianServices,
  ),
  CartModel(
    name: 'الإطارات والعجلات',
    brand: 'الماركة',
    quantity: 0,
    price: 200,
    imageUrl: Assets.imagesTechnicianServices,
  ),
  CartModel(
    name: 'الإطارات والعجلات',
    brand: 'الماركة',
    quantity: 0,
    price: 200,
    imageUrl: Assets.imagesTechnicianServices,
  ),
  CartModel(
    name: 'الإطارات والعجلات',
    brand: 'الماركة',
    quantity: 0,
    price: 200,
    imageUrl: Assets.imagesTechnicianServices,
  ),
];
