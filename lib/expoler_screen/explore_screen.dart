import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:one_month_project/expoler_screen/expler_model.dart';
import 'package:one_month_project/expoler_screen/exploer_details_screen.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  TextEditingController searchClt = TextEditingController();

  List<ExplerModel> filteredExplore = List.from(explore);
  List<ExplerModels> filteredDetails = List.from(details);

  @override
  void initState() {
    super.initState();
    searchClt.addListener(_onSearchChanged);
  }

  void _onSearchChanged() {
    String query = searchClt.text.toLowerCase();

    setState(() {
      if (query.isEmpty) {

        filteredExplore = List.from(explore);
        filteredDetails = List.from(details);
      } else {

        List<ExplerModel> matchingExplore = explore
            .where((item) => item.tite.toLowerCase().contains(query))
            .toList();
        List<ExplerModel> othersExplore = explore
            .where((item) => !item.tite.toLowerCase().contains(query))
            .toList();

        filteredExplore = [...matchingExplore, ...othersExplore];

        List<ExplerModels> matchingDetails = details
            .where((item) => item.tite.toLowerCase().contains(query))
            .toList();
        List<ExplerModels> othersDetails = details
            .where((item) => !item.tite.toLowerCase().contains(query))
            .toList();

        filteredDetails = [...matchingDetails, ...othersDetails];
      }
    });
  }

  @override
  void dispose() {
    searchClt.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(14.0),
          child: Column(
            children: [
              SizedBox(height: 20.0),
              Text(
                "Find Products",
                style: TextStyle(
                  fontSize: 22.0,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 30.0),
              TextFormField(
                controller: searchClt,
                decoration: InputDecoration(
                  labelText: "Search",
                  hintText: "Search your Products",
                  border: OutlineInputBorder(),
                  suffixIcon: Icon(Icons.search, color: Colors.white),
                ),
              ),
              SizedBox(height: 40.0),
              GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemCount: filteredExplore.length,
                itemBuilder: (context, index) {
                  final exp = filteredExplore[index];
                  return InkWell(
                    onTap: () {
                      Get.to(ExploerDetailsScreen());
                      // Navigator.push(
                      //   context,
                      //   MaterialPageRoute(
                      //     builder: (context) => ExploerDetailsScreen(),
                      //   ),
                      // );
                    },
                    child: Card(
                      color: CardColor[index % CardColor.length],
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            SizedBox(height: 20.0),
                            Image.asset(exp.image, height: 90.0, width: 140.0),
                            SizedBox(height: 20.0),
                            Text(
                              exp.tite,
                              style: TextStyle(
                                fontSize: 14.0,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
              GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemCount: filteredDetails.length,
                itemBuilder: (context, index) {
                  final exps = filteredDetails[index];
                  return Card(
                    color: CardColor[index % CardColor.length],
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          SizedBox(height: 10.0),
                          Image.asset(exps.image, height: 70.0, width: 140.0),
                          SizedBox(height: 10.0),
                          Text(
                            exps.tite,
                            style: TextStyle(
                              fontSize: 10.0,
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
            ],
          ),
        ),
      ),
    );
  }
}
