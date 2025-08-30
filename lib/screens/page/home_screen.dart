import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:loginapp/model/product.dart';
import 'package:loginapp/screens/product_detals.dart';
import 'package:loginapp/urla.dart';
import 'package:http/http.dart' as http;

import '../CardScreen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool inProgress = false;
  List<Product> productList = [];

// API Call
  Future<void> getProductList() async {
    inProgress = true;
    setState(() {});

    final Response response = await http.get(Uri.parse(Urls.baseUrl));
    if (response.statusCode == 200) {
      List data = jsonDecode(response.body);
      productList = data.map((e) => Product.fromJson(e)).toList();
      setState(() {});
    } else {
      print(response.statusCode);
    }
    inProgress = false;
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    getProductList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pink,
        title:const Text('Product List',style: TextStyle(color: Colors.white),),
        actions: [
          IconButton(
              onPressed: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => CardScreen()));
              },
              icon: const Icon(Icons.card_giftcard,color: Colors.white,))
        ],
      ),
      body: inProgress
          ? const Center(child: CircularProgressIndicator())
          : GridView.builder(
              itemCount: productList.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 0.8,
              ),
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ProductDetails(
                          product: productList[index],
                        ),
                      ),
                    );
                  },
                  child: Card(
                    elevation: 5,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            height: 120,
                            child: Center(
                              child: Image.network(productList[index].image),
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Text(
                            productList[index].title.length > 30
                                ? "${productList[index].title.substring(0, 30)}..."
                                : productList[index].title,
                            style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 0.6),
                          ),
                          Text(
                            '${productList[index].price} \$',
                            style: TextStyle(fontSize: 16),
                          ),
                          Row(
                            children: [
                              Icon(
                                Icons.star,
                                size: 16,
                                color: Colors.yellow.shade100,
                              ),
                              SizedBox(
                                width: 5,
                              ),
                              Text(
                                '4.5 ( sold 4 ) ',
                                style: TextStyle(color: Colors.grey),
                              )
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                );
              }),
    );
  }
}
