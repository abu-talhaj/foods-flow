import 'package:flutter/cupertino.dart';

class ExplerModel {
  String image;
  String tite;

  ExplerModel({required this.image, required this.tite});
}

class ExplerModels {
  String image;
  String tite;
  double price;

  ExplerModels({required this.image, required this.tite, required this.price});
}


class CartItem {
  ExplerModels product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});
  double get totalPrice => product.price * quantity;
}





List<ExplerModels> details = [
  ExplerModels(
    image: "assets/images/png/e15.png",
    tite: "Diet Coke",
    price: 29.99,
  ),
  ExplerModels(
    image: "assets/images/png/e16.png",
    tite: "Sprite Can",
    price: 29.99,
  ),
  ExplerModels(
    image: "assets/images/png/e17.png",
    tite: "Apple & Grape Juice",
    price: 29.99,
  ),
  ExplerModels(
    image: "assets/images/png/e18.png",
    tite: "Orenge Juice",
    price: 29.99,
  ),
  ExplerModels(
    image: "assets/images/png/e19.png",
    tite: "Coca Cola Can",
    price: 29.99,
  ),
  ExplerModels(
    image: "assets/images/png/e20.png",
    tite: "Pepsi Can",
    price: 29.99,
  ),
  ExplerModels(
    image: "assets/images/png/e15.png",
    tite: "Diet Coke",
    price: 29.99,
  ),
  ExplerModels(
    image: "assets/images/png/e16.png",
    tite: "Sprite Can",
    price: 29.99,
  ),
  ExplerModels(
    image: "assets/images/png/e17.png",
    tite: "Apple & Grape Juice",
    price: 29.99,
  ),
  ExplerModels(
    image: "assets/images/png/e18.png",
    tite: "Orenge Juice",
    price: 29.99,
  ),
  ExplerModels(
    image: "assets/images/png/e19.png",
    tite: "Coca Cola Can",
    price: 29.99,
  ),
  ExplerModels(
    image: "assets/images/png/e20.png",
    tite: "Pepsi Can",
    price: 29.99,
  ),
  ExplerModels(image: "assets/images/png/e1.png", tite: "Pulses", price: 29.99),
  ExplerModels(image: "assets/images/png/e2.png", tite: "Rice", price: 29.99),
  ExplerModels(
    image: "assets/images/png/e3.png",
    tite: "Fresh Fruits& Vegetable",
    price: 29.99,
  ),
  ExplerModels(
    image: "assets/images/png/e4.png",
    tite: "Cooking Oil & Ghee",
    price: 29.99,
  ),
  ExplerModels(
    image: "assets/images/png/e5.png",
    tite: "Meat & Fish",
    price: 29.99,
  ),
  ExplerModels(
    image: "assets/images/png/e6.png",
    tite: "Bakery & Snacks",
    price: 29.99,
  ),
  ExplerModels(
    image: "assets/images/png/e7.png",
    tite: "Dairy & Eggs",
    price: 29.99,
  ),
  ExplerModels(
    image: "assets/images/png/e8.png",
    tite: "Beverages",
    price: 29.99,
  ),
  ExplerModels(
    image: "assets/images/png/e9.png",
    tite: "Egg Chicken Red",
    price: 29.99,
  ),
  ExplerModels(
    image: "assets/images/png/e10.png",
    tite: "Egg Chicken white",
    price: 29.99,
  ),
  ExplerModels(
    image: "assets/images/png/e11.png",
    tite: "Egg pasta",
    price: 29.99,
  ),
  ExplerModels(
    image: "assets/images/png/e12.png",
    tite: "Egg Noodles",
    price: 29.99,
  ),
  ExplerModels(
    image: "assets/images/png/e13.png",
    tite: "Mayonnais Eggless",
    price: 29.99,
  ),
  ExplerModels(
    image: "assets/images/png/e14.png",
    tite: "Egg Noodles",
    price: 29.99,
  ),
];

List<ExplerModel> explore = [
  ExplerModel(image: "assets/images/png/e1.png", tite: "Pulses"),
  ExplerModel(image: "assets/images/png/e2.png", tite: "Rice"),
  ExplerModel(
    image: "assets/images/png/e3.png",
    tite: "Fresh Fruits& Vegetable",
  ),
  ExplerModel(image: "assets/images/png/e4.png", tite: "Cooking Oil & Ghee"),
  ExplerModel(image: "assets/images/png/e5.png", tite: "Meat & Fish"),
  ExplerModel(image: "assets/images/png/e6.png", tite: "Bakery & Snacks"),
  ExplerModel(image: "assets/images/png/e7.png", tite: "Dairy & Eggs"),
  ExplerModel(image: "assets/images/png/e8.png", tite: "Beverages"),
  ExplerModel(image: "assets/images/png/e9.png", tite: "Egg Chicken Red"),
  ExplerModel(image: "assets/images/png/e10.png", tite: "Egg Chicken white"),
  ExplerModel(image: "assets/images/png/e11.png", tite: "Egg pasta"),
  ExplerModel(image: "assets/images/png/e12.png", tite: "Egg Noodles"),
  ExplerModel(image: "assets/images/png/e13.png", tite: "Mayonnais Eggless"),
  ExplerModel(image: "assets/images/png/e14.png", tite: "Egg Noodles"),
  ExplerModel(image: "assets/images/png/e15.png", tite: "Diet Coke"),
  ExplerModel(image: "assets/images/png/e16.png", tite: "Sprite Can"),
  ExplerModel(image: "assets/images/png/e17.png", tite: "Apple & Grape Juice"),
  ExplerModel(image: "assets/images/png/e18.png", tite: "Orenge Juice"),
  ExplerModel(image: "assets/images/png/e19.png", tite: "Coca Cola Can"),
  ExplerModel(image: "assets/images/png/e20.png", tite: "Pepsi Can"),
];

List<Color> CardColor = [
  Color(0xff53B175B2),
  Color(0xffF8A44CB2),
  Color(0xffF7A593),
  Color(0xffD3B0E0),
  Color(0xffFDE598),
  Color(0xff53B175B2),
  Color(0xffF8A44CB2),
  Color(0xffF7A593),
  Color(0xffD3B0E0),
  Color(0xffFDE598),
  Color(0xff53B175B2),
  Color(0xffF8A44CB2),
  Color(0xffF7A593),
  Color(0xffD3B0E0),
  Color(0xffFDE598),
  Color(0xff53B175B2),
  Color(0xffF8A44CB2),
  Color(0xffF7A593),
  Color(0xffD3B0E0),
  Color(0xffFDE598),
  Color(0xff53B175B2),
  Color(0xffF8A44CB2),
  Color(0xffF7A593),
  Color(0xffD3B0E0),
  Color(0xffFDE598),
  Color(0xff53B175B2),
  Color(0xffF8A44CB2),
  Color(0xffF7A593),
  Color(0xffD3B0E0),
  Color(0xffFDE598),
  Color(0xff53B175B2),
  Color(0xffF8A44CB2),
  Color(0xffF7A593),
  Color(0xffD3B0E0),
  Color(0xffFDE598),
  Color(0xff53B175B2),
  Color(0xffF8A44CB2),
  Color(0xffF7A593),
  Color(0xffD3B0E0),
  Color(0xffFDE598),
  Color(0xff53B175B2),
  Color(0xffF8A44CB2),
  Color(0xffF7A593),
  Color(0xffD3B0E0),
  Color(0xffFDE598),
  Color(0xff53B175B2),
  Color(0xffF8A44CB2),
  Color(0xffF7A593),
  Color(0xffD3B0E0),
  Color(0xffFDE598),
  Color(0xff53B175B2),
  Color(0xffF8A44CB2),
  Color(0xffF7A593),
  Color(0xffD3B0E0),
  Color(0xffFDE598),
  Color(0xff53B175B2),
  Color(0xffF8A44CB2),
  Color(0xffF7A593),
  Color(0xffD3B0E0),
  Color(0xffFDE598),
  Color(0xff53B175B2),
  Color(0xffF8A44CB2),
  Color(0xffF7A593),
  Color(0xffD3B0E0),
  Color(0xffFDE598),
  Color(0xff53B175B2),
  Color(0xffF8A44CB2),
  Color(0xffF7A593),
  Color(0xffD3B0E0),
  Color(0xffFDE598),
  Color(0xff53B175B2),
  Color(0xffF8A44CB2),
  Color(0xffF7A593),
  Color(0xffD3B0E0),
  Color(0xffFDE598),
  Color(0xff53B175B2),
  Color(0xffF8A44CB2),
  Color(0xffF7A593),
  Color(0xffD3B0E0),
  Color(0xffFDE598),
];
