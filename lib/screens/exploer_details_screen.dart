import 'package:flutter/material.dart';
import 'package:one_month_project/models/expler_model.dart';

class ExploerDetailsScreen extends StatefulWidget {
  const ExploerDetailsScreen({super.key});

  @override
  State<ExploerDetailsScreen> createState() => _ExploerDetailsScreenState();
}

class _ExploerDetailsScreenState extends State<ExploerDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: InkWell(
          onTap: () {
            Navigator.pop(context);
          },
          child: Icon(Icons.arrow_back, color: Colors.black),
        ),
        title: Text(
          "Beverages",
          style: TextStyle(
            fontSize: 22.0,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(14.0),
        child: Column(
          children: [
            Expanded(
              child: GridView.builder(
                shrinkWrap: true,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemCount: details.length,
                itemBuilder: (context, index) {
                  final exps = details[index];
                  return Card(
                    color: CardColor[index % CardColor.length],
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          SizedBox(height: 10.0),
                          Image.asset(exps.image, height: 70.0, width: 140.0),
                          SizedBox(height: 17.0),
                          Text(
                            exps.tite,
                            style: TextStyle(
                              fontSize: 14.0,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    " \$ ${exps.price}",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black,
                                    ),
                                  ),
                                  ElevatedButton(
                                    onPressed: () {},
                                    child: Icon(Icons.add, color: Colors.white),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Color(0xff53B175B2),
                                      // backgroundColor: Colors.green
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
