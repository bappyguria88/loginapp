import 'package:hive/hive.dart';
part 'image_model.g.dart';

@HiveType(typeId: 2)
class ImageModel {
  ImageModel(
      {required this.image});

  @HiveField(0)
  String image;
}
