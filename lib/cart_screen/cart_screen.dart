import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:one_month_project/expoler_screen/expler_model.dart';
import 'package:one_month_project/favourite_screen/favourite_controller.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  List<CartItem> cartItems = details.map((e) => CartItem(product: e)).toList();
  final FavoriteController favoriteController = Get.put(FavoriteController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.brown,
        title: Text(
          "My Cart",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(10.0),
        child: ListView.builder(
          itemCount: cartItems.length,
          itemBuilder: (context, index) {
            final pd = cartItems[index];
            return Expanded(
              child: Container(
                height: 180,
                width: double.infinity,
                child: Card(
                  color: CardColor[index % CardColor.length],
                  child: Row(
                    children: [
                      SizedBox(width: 10.0),
                      Container(
                        height: 100,
                        width: 100,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage(pd.product.image),
                          ),
                        ),
                      ),
                      SizedBox(width: 12.0),
                      Expanded(
                        child: Column(
                          children: [
                            SizedBox(height: 40.0),
                            Text(
                              pd.product.tite,
                              style: TextStyle(
                                fontSize: 18.0,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                            SizedBox(height: 20),
                            Text(
                              "Price: \$${pd.totalPrice.toStringAsFixed(2)}",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 10.0),
                            Expanded(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  IconButton(
                                    onPressed: () {
                                      if (pd.quantity > 1) {
                                        setState(() {
                                          pd.quantity--;
                                        });
                                      }
                                    },
                                    icon: Icon(
                                      Icons.remove,
                                      color: Colors.green,
                                    ),
                                  ),
                                  Text(pd.quantity.toString()),
                                  IconButton(
                                    onPressed: () {
                                      setState(() {
                                        pd.quantity++;
                                      });
                                    },
                                    icon: Icon(Icons.add, color: Colors.green),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 60),
                              child: IconButton(
                                onPressed: () {},
                                icon: Icon(Icons.clear, color: Colors.red),
                              ),
                            ),
                            SizedBox(height: 70.0),
                            Padding(
                              padding: const EdgeInsets.only(left: 60),
                              child: Obx(() {
                                bool isFav = favoriteController.isFavorite(
                                  pd.product,
                                );
                                return IconButton(
                                  onPressed: () {
                                    favoriteController.toggleFavorite(
                                      pd.product,
                                    );
                                  },
                                  icon: Icon(
                                    isFav
                                        ? Icons.favorite
                                        : Icons.favorite_border,
                                    color: isFav ? Colors.red : Colors.black,
                                  ),
                                );
                              }),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
