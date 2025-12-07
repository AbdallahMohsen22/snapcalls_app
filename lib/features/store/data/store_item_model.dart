import 'package:snapcalls_app/generated/assets.dart';

class StoreItemModel {
  StoreItemModel({
    required this.name,
    required this.image,
    required this.price,
    this.isFavourite = false,
  });
  final String name;
  final String image;
  final double price;
  bool isFavourite;
}

final List<StoreItemModel> storeItems = [
  StoreItemModel(
    name: "الإطارات والعجلات",
    image: Assets.imagesTiresAndWheelsServices,
    price: 40,
  ),
  StoreItemModel(
    name: "الإطارات والعجلات",
    image: Assets.imagesTiresAndWheelsServices,
    price: 40,
  ),
  StoreItemModel(
    name: "الإطارات والعجلات",
    image: Assets.imagesTiresAndWheelsServices,
    price: 40,
  ),
  StoreItemModel(
    name: "الإطارات والعجلات",
    image: Assets.imagesTiresAndWheelsServices,
    price: 40,
  ),
];
