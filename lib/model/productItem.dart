import 'package:hive/hive.dart';
part 'productItem.g.dart';

@HiveType(typeId: 1)
class ProductItem {
  ProductItem(
      {required this.id,
      required this.title,
      required this.description,
      required this.price,
      required this.image,
      required this.category});
  @HiveField(0)
  int id;

  @HiveField(1)
  String title;

  @HiveField(2)
  String description;

  @HiveField(3)
  double price;

  @HiveField(4)
  String image;

  @HiveField(5)
  String category;
}
