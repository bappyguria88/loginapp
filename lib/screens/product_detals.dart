import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:loginapp/model/product.dart';
import 'package:loginapp/model/productItem.dart';

class ProductDetails extends StatefulWidget {
  const ProductDetails({super.key, required this.product});
  final Product product;
  @override
  State<ProductDetails> createState() => _ProductDetailsState();
}

class _ProductDetailsState extends State<ProductDetails> {
  int count = 1;
  @override
  Widget build(BuildContext context) {
    var cart = Hive.box<ProductItem>('cartList');
    return Scaffold(
      appBar: AppBar(
        title:const Text('Product Details'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 200,
                decoration: BoxDecoration(),
                child: Center(child: Image.network(widget.product.image)),
              ),
              SizedBox(
                height: 20,
              ),
              Text(
                widget.product.title,
                style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.2),
              ),
              SizedBox(
                height: 15,
              ),
              Text(
                widget.product.description,
                style: TextStyle(fontSize: 16, letterSpacing: 0.2),
              ),
              SizedBox(
                height: 15,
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
                    '4.5 ( 78 ) ',
                    style: TextStyle(color: Colors.grey, fontSize: 16),
                  )
                ],
              ),
              SizedBox(
                height: 15,
              ),
              Text(
                '${widget.product.price * count} \$',
                style: TextStyle(fontSize: 16),
              ),
              SizedBox(height: 20,),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.pinkAccent,
                      foregroundColor: Colors.white),
                  onPressed: () {
                    cart.put(
                      widget.product.id,
                      ProductItem(
                        id: widget.product.id,
                        title: widget.product.title,
                        description: widget.product.description,
                        price: widget.product.price,
                        image: widget.product.image,
                        category: widget.product.category,
                      ),
                    );
                    ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Product Add Success'),
                          ),
                        );
                  },
                  child: Text('Add To Cart'),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
