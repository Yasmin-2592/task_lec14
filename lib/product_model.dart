import 'package:flutter/material.dart';

class ProductModel {
  String image;
  String title;
  String subTitle;
  int count;
  double price;
  ProductModel({
    required this.image,
    required this.title,
    required this.subTitle,
    required this.count,
    required this.price,
  });
}

List<ProductModel> allCartProducts = [
  ProductModel(
    image: "assets/92f1ea7dcce3b5d06cd1b1418f9b9413 3 (1).png",
    title: "Bell Pepper Red",
    subTitle: "1kg, Price",
    count: 1,
    price: 4.99,
  ),

  ProductModel(
    image: "assets/pngfuel 16.png",
    title: "Egg Chicken Red",
    subTitle: "4pcs, Price",
    count: 1,
    price: 1.99,
  ),
  ProductModel(
    image: "assets/banana.png",
    title: "Organic Bananas",
    subTitle: "12kg, Price",
    count: 1,
    price: 3.00,
  ),
  ProductModel(
    image: "assets/pngfuel 3.png",
    title: "Ginger",
    subTitle: "250gm, Price",
    count: 1,
    price: 2.99,
  ),
];

List<ProductModel> beveragesProducts = [
  ProductModel(
    image: "assets/pngfuel 11.png",
    title: "Diet Coke",
    subTitle: "355ml, Price",
    count: 1,
    price: 1.99,
  ),
  ProductModel(
    image: "assets/pngfuel 12.png",
    title: "Sprite Can",
    subTitle: "325ml, Price",
    count: 1,
    price: 1.50,
  ),
  ProductModel(
    image: "assets/tree-top-juice-apple-grape-64oz 1.png",
    title: "Apple & Grape \n Juice",
    subTitle: "2L, Price",
    count: 1,
    price: 15.99,
  ),
  ProductModel(
    image: "assets/tree-top-juice-apple-grape-64oz 1 (1).png",
    title: "Orenge Juice",
    subTitle: "2L, Price",
    count: 1,
    price: 15.99,
  ),

  ProductModel(
    image: "assets/pngfuel 13.png",
    title: "Coca Cola Can",
    subTitle: "325ml, Price",
    count: 1,
    price: 4.99,
  ),

  ProductModel(
    image: "assets/pngfuel 14.png",
    title: "Pepsi Can ",
    subTitle: "330ml, Price",
    count: 1,
    price: 4.99,
  ),
];
