import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:one_month_project/controller/favourite_controller.dart';
import 'package:one_month_project/models/expler_model.dart';

class FavouriteScreen extends StatefulWidget {
  const FavouriteScreen({super.key});

  @override
  State<FavouriteScreen> createState() => _FavouriteScreenState();
}

class _FavouriteScreenState extends State<FavouriteScreen> {
  final FavoriteController favoriteController = Get.find<FavoriteController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.brown,
        title: Text(
          "Favourites Products",
          style: TextStyle(fontSize: 22.0, color: Colors.black),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(10.0),
        child: Obx(() {
          if (favoriteController.favoriteItems.isEmpty) {
            return Center(child: Text("No favourites yet"));
          }
          return ListView.builder(
            itemCount: favoriteController.favoriteItems.length,
            itemBuilder: (context, index) {
              final bd = favoriteController.favoriteItems[index];
              return Card(
                color: CardColor[index % CardColor.length],
                child: ListTile(
                  leading: Image(
                    image: AssetImage(bd.image),
                    height: 30,
                    width: 40,
                  ),
                  title: Text(
                    bd.tite,
                    style: TextStyle(
                      fontSize: 20.0,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Text(
                    "\$${bd.price}",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  trailing: IconButton(
                    onPressed: () {
                      favoriteController.toggleFavorite(bd);
                    },
                    icon: Icon(Icons.delete, color: Colors.red),
                  ),
                ),
              );
            },
          );
        }),
      ),
    );
  }
}
