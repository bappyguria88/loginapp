import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:loginapp/model/productItem.dart';

class CardScreen extends StatefulWidget {
  const CardScreen({super.key});

  @override
  State<CardScreen> createState() => _CardScreenState();
}

class _CardScreenState extends State<CardScreen> {
  // int count = 1;
  Map<int, int> itemCounts = {};

  double calculateTotal(Box<ProductItem> cartBox) {
    double total = 0;
    for (int i = 0; i < cartBox.length; i++) {
      var cartItem = cartBox.getAt(i);
      if (cartItem != null) {
        int count = itemCounts[i] ?? 1;
        total += cartItem.price * count;
      }
    }
    return total;
  }

var cardBox = Hive.box<ProductItem>('cartList');
  @override
  Widget build(BuildContext context) {
    

    return Scaffold(
        appBar: AppBar(
          actions: [IconButton(onPressed: (){
            setState(() {
              cardBox.clear();
              ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('All Cart Deleate'),
                        ),
                      );
            });
          }, icon:const Icon(Icons.delete))],
          title: const Text('Catd Llist'),
          backgroundColor: Colors.pink,
          foregroundColor: Colors.white,
        ),
        body: Column(
          children: [
            Expanded(
              child: cardBox.length == 0 ? const Center(child: Text('No Product Add')) : ListView.builder(
                itemCount: cardBox.length,
                itemBuilder: (context, index) {
                  var cartItem = cardBox.getAt(index);
                  int count = itemCounts[index] ?? 1;
                  return Card(
                    child: ListTile(
                      onLongPress: (){
                        setState(() {
                          cardBox.deleteAt(index);
                          ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Item Deleated'),
                        ),
                      );
                        });
                      },
                      title: Text(
                        cartItem!.title,
                        style: const TextStyle(
                            fontSize: 24, fontWeight: FontWeight.bold),
                      ),
                      subtitle: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${cartItem.price * count}',
                            style: const TextStyle(fontSize: 18),
                          ),
                          Row(
                            children: [
                              IconButton(
                                  onPressed: () {
                                    if (1 < count) {
                                      setState(() {
                                        itemCounts[index] = count - 1;
                                      });
                                    }
                                  },
                                  icon: const Icon(Icons.remove)),
                              Text(count.toString()),
                              IconButton(
                                  onPressed: () {
                                    if (0 < count) {
                                      setState(() {
                                        itemCounts[index] = count + 1;
                                      });
                                    }
                                  },
                                  icon: const Icon(Icons.add)),
                            ],
                          ),
                        ],
                      ),
                      trailing: Image.network(
                        cartItem.image,
                        width: 100,
                      ),
                    ),
                  );
                },
              ),
            ),
            Container(
        
              decoration:const BoxDecoration(color: Colors.pink),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                  Text('৳ ${calculateTotal(cardBox)}',style:const TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 20),),
                  ElevatedButton(onPressed: (){
                    ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Buy Success'),
                        ),
                      );
                  }, child:const Text('Buy'))
                ],),
              ),
            )
          ],
        ));
  }
}
