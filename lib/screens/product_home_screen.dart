import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:one_month_project/service/products_apicall_service.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class ProductHomeScreen extends StatefulWidget {
  const ProductHomeScreen({super.key});

  @override
  State<ProductHomeScreen> createState() => _ProductHomeScreenState();
}

class _ProductHomeScreenState extends State<ProductHomeScreen> {
  final TextEditingController searchClt = TextEditingController();
  @override
  void dispose() {
    super.dispose();
    searchClt.dispose();
  }

  int AnimatedIndex = 0;
  int item = 0;

  final ProductsApicallService apical = ProductsApicallService();
  List<dynamic>? products;

  bool showAll = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Productsload();
  }

  Future<void> Productsload() async {
    final response = await apical.getProducts();
    setState(() {
      products = response;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(10.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 30.0),
              Image(
                image: AssetImage("assets/images/png/Vector.png"),
                height: 30,
                width: 40,
              ),
              SizedBox(height: 10.0),
              Text(
                "Dhaka,Bangladesh",
                style: TextStyle(
                  fontSize: 20.0,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 20.0),
              TextFormField(
                controller: searchClt,
                decoration: InputDecoration(
                  hintText: "Search your products",
                  labelText: "search",
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 20.0),
              CarouselSlider(
                items: SliderContainer,
                options: CarouselOptions(
                  height: 100.0,
                  enlargeCenterPage: true,
                  autoPlay: true,
                  viewportFraction: 0.9,
                  autoPlayAnimationDuration: Duration(seconds: 3),
                ),
              ),
              SizedBox(height: 12.0),
              AnimatedSmoothIndicator(
                activeIndex: AnimatedIndex,
                count: SliderContainer.length,
                effect: WormEffect(
                  dotHeight: 8,
                  dotWidth: 6,
                  spacing: 6,
                  dotColor: Colors.green.shade400,
                  activeDotColor: Colors.red.shade200,
                  paintStyle: PaintingStyle.fill,
                ),
              ),
              SizedBox(height: 20.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Exclusive Offer",
                    style: TextStyle(fontSize: 20.0, color: Colors.black),
                  ),
                  InkWell(
                    onTap: () {},
                    child: Text(
                      "See all",
                      style: TextStyle(fontSize: 18.0, color: Colors.green),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12.0),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    Container(
                      height: 200.0,
                      width: 200.0,
                      child: Card(
                        child: Column(
                          children: [
                            SizedBox(height: 5.0),
                            Image.asset(
                              "assets/images/png/banana.png",
                              height: 70.0,
                              // width: 30.0,
                            ),
                            SizedBox(height: 10.0),
                            Text(
                              "Organic Banana",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text(
                              "7 pic,Priceg",
                              style: TextStyle(fontWeight: FontWeight.w400),
                            ),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      "\$4.99",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    FloatingActionButton(
                                      onPressed: () {},
                                      child: Icon(
                                        Icons.add,
                                        color: Colors.white,
                                      ),
                                      backgroundColor: Colors.green,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Container(
                      height: 200.0,
                      width: 200.0,
                      child: Card(
                        child: Column(
                          children: [
                            Image.asset(
                              "assets/images/png/apple.png",
                              height: 70.0,
                              // width: 30.0,
                            ),
                            SizedBox(height: 10.0),
                            Text(
                              "Red apple",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text(
                              "1 kg,Priceg",
                              style: TextStyle(fontWeight: FontWeight.w400),
                            ),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      "\$4.99",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    FloatingActionButton(
                                      onPressed: () {},
                                      child: Icon(
                                        Icons.add,
                                        color: Colors.white,
                                      ),
                                      backgroundColor: Colors.green,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Container(
                      height: 200.0,
                      width: 200.0,
                      child: Card(
                        child: Column(
                          children: [
                            Image.asset(
                              "assets/images/png/redbel.png",
                              height: 70.0,
                              // width: 30.0,
                            ),
                            SizedBox(height: 10.0),
                            Text(
                              "Bell pepar red",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text(
                              "1 kg,Priceg",
                              style: TextStyle(fontWeight: FontWeight.w400),
                            ),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      "\$4.99",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    FloatingActionButton(
                                      onPressed: () {},
                                      child: Icon(
                                        Icons.add,
                                        color: Colors.white,
                                      ),
                                      backgroundColor: Colors.green,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Best Selling",
                    style: TextStyle(fontSize: 20.0, color: Colors.black),
                  ),
                  InkWell(
                    onTap: () {},
                    child: Text(
                      "See all",
                      style: TextStyle(fontSize: 18.0, color: Colors.green),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12.0),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    Container(
                      height: 200.0,
                      width: 200.0,
                      child: Card(
                        child: Column(
                          children: [
                            Image.asset(
                              "assets/images/png/redbel.png",
                              height: 70.0,
                              // width: 30.0,
                            ),
                            SizedBox(height: 10.0),
                            Text(
                              "Bell pepar red",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text(
                              "1 kg,Priceg",
                              style: TextStyle(fontWeight: FontWeight.w400),
                            ),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      "\$4.99",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    FloatingActionButton(
                                      onPressed: () {},
                                      child: Icon(
                                        Icons.add,
                                        color: Colors.white,
                                      ),
                                      backgroundColor: Colors.green,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    Container(
                      height: 200.0,
                      width: 200.0,
                      child: Card(
                        child: Column(
                          children: [
                            Image.asset(
                              "assets/images/png/ginger.png",
                              height: 70.0,
                              // width: 30.0,
                            ),
                            SizedBox(height: 10.0),
                            Text(
                              "Ginger",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text(
                              "250 g,Priceg",
                              style: TextStyle(fontWeight: FontWeight.w400),
                            ),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      "\$4.99",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    FloatingActionButton(
                                      onPressed: () {},
                                      child: Icon(
                                        Icons.add,
                                        color: Colors.white,
                                      ),
                                      backgroundColor: Colors.green,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    Container(
                      height: 200.0,
                      width: 200.0,
                      child: Card(
                        child: Column(
                          children: [
                            Image.asset(
                              "assets/images/png/apple.png",
                              height: 70.0,
                              // width: 30.0,
                            ),
                            SizedBox(height: 10.0),
                            Text(
                              "Red apple",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text(
                              "1 kg,Priceg",
                              style: TextStyle(fontWeight: FontWeight.w400),
                            ),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      "\$4.99",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    FloatingActionButton(
                                      onPressed: () {},
                                      child: Icon(
                                        Icons.add,
                                        color: Colors.white,
                                      ),
                                      backgroundColor: Colors.green,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Groceries",
                    style: TextStyle(fontSize: 20.0, color: Colors.black),
                  ),
                  InkWell(
                    onTap: () {},
                    child: Text(
                      "See all",
                      style: TextStyle(fontSize: 18.0, color: Colors.green),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12.0),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    Container(
                      height: 100.0,
                      width: 260.0,
                      child: Card(
                        color: Color(0xffF8A44C),
                        child: Padding(
                          padding: const EdgeInsets.all(14.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Image.asset(
                                "assets/images/png/pulses.png",
                                height: 70,
                                width: 90,
                              ),
                              Text(
                                "Pulses",
                                style: TextStyle(
                                  fontSize: 18.0,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Container(
                      height: 100.0,
                      width: 260.0,
                      child: Card(
                        color: Color(0xffF8A44C),
                        child: Padding(
                          padding: const EdgeInsets.all(14.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Image.asset(
                                "assets/images/png/rice.png",
                                height: 70,
                                width: 90,
                              ),
                              Text(
                                "Rice",
                                style: TextStyle(
                                  fontSize: 18.0,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Container(
                      height: 100.0,
                      width: 260.0,
                      child: Card(
                        color: Color(0xffF8A44C),
                        child: Padding(
                          padding: const EdgeInsets.all(14.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Image.asset(
                                "assets/images/png/pulses.png",
                                height: 70,
                                width: 90,
                              ),
                              Text(
                                "Pulses",
                                style: TextStyle(
                                  fontSize: 18.0,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 12.0),
              SingleChildScrollView(
                // scrollDirection: Axis.vertical,
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    Container(
                      height: 200.0,
                      width: 200.0,
                      child: Card(
                        child: Column(
                          children: [
                            Image.asset(
                              "assets/images/png/beef.png",
                              height: 70.0,
                              // width: 30.0,
                            ),
                            SizedBox(height: 10.0),
                            Text(
                              "Beef Bone",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text(
                              "1 kg,Priceg",
                              style: TextStyle(fontWeight: FontWeight.w400),
                            ),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      "\$4.99",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    FloatingActionButton(
                                      onPressed: () {},
                                      child: Icon(
                                        Icons.add,
                                        color: Colors.white,
                                      ),
                                      backgroundColor: Colors.green,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    Container(
                      height: 200.0,
                      width: 200.0,
                      child: Card(
                        child: Column(
                          children: [
                            Image.asset(
                              "assets/images/png/cheken.png",
                              height: 70.0,
                              // width: 30.0,
                            ),
                            SizedBox(height: 10.0),
                            Text(
                              "Broiler Chicken",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text(
                              "2 kg,Priceg",
                              style: TextStyle(fontWeight: FontWeight.w400),
                            ),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      "\$4.99",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    FloatingActionButton(
                                      onPressed: () {},
                                      child: Icon(
                                        Icons.add,
                                        color: Colors.white,
                                      ),
                                      backgroundColor: Colors.green,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Container(
                      height: 200.0,
                      width: 200.0,
                      child: Card(
                        child: Column(
                          children: [
                            Image.asset(
                              "assets/images/png/beef.png",
                              height: 70.0,
                              // width: 30.0,
                            ),
                            SizedBox(height: 10.0),
                            Text(
                              "Beef Bone",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text(
                              "1 kg,Priceg",
                              style: TextStyle(fontWeight: FontWeight.w400),
                            ),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      "\$4.99",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    FloatingActionButton(
                                      onPressed: () {},
                                      child: Icon(
                                        Icons.add,
                                        color: Colors.white,
                                      ),
                                      backgroundColor: Colors.green,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

final List<Widget> SliderContainer = [
  Container(
    height: 30,
    width: 400,
    decoration: BoxDecoration(
      color: Color(0xffF8A44C),
      image: DecorationImage(
        image: AssetImage("assets/images/png/slider01.png"),
        fit: BoxFit.cover,
      ),
    ),
    child: Row(
      children: [
        SizedBox(width: 50.0),
        Image.asset(
          "assets/images/png/sileder02.png",
          height: 80.0,
          width: 100.0,
        ),
        SizedBox(width: 10.0),
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              "Fresh Vegetables",
              style: TextStyle(
                fontSize: 14.0,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 5.0),
            Text(
              " Get Up to 40% OFF",
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: Colors.green,
              ),
            ),
          ],
        ),
      ],
    ),
  ),

  Container(
    height: 30,
    width: 400,
    decoration: BoxDecoration(
      color: Color(0xffF8A44C),
      image: DecorationImage(
        image: AssetImage("assets/images/png/slider01.png"),
        fit: BoxFit.cover,
      ),
    ),
    child: Row(
      children: [
        Image.asset(
          "assets/images/png/sileder02.png",
          height: 30.0,
          width: 40.0,
        ),
        SizedBox(width: 10.0),
        Column(
          children: [
            Text("jsdoissjlksdjsd"),
            SizedBox(height: 10.0),
            Text("lsjdklsdfkldsj"),
          ],
        ),
      ],
    ),
  ),

  Container(
    height: 30,
    width: 400,
    decoration: BoxDecoration(
      color: Color(0xffF8A44C),
      image: DecorationImage(
        image: AssetImage("assets/images/png/slider01.png"),
        fit: BoxFit.cover,
      ),
    ),
    child: Row(
      children: [
        Image.asset(
          "assets/images/png/sileder02.png",
          height: 30.0,
          width: 40.0,
        ),
        SizedBox(width: 10.0),
        Column(
          children: [
            Text("jsdoissjlksdjsd"),
            SizedBox(height: 10.0),
            Text("lsjdklsdfkldsj"),
          ],
        ),
      ],
    ),
  ),
];
