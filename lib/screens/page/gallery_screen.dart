import 'dart:io';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'package:loginapp/model/image_model.dart';

class GalleryScreen extends StatefulWidget {
  const GalleryScreen({super.key});

  @override
  State<GalleryScreen> createState() => _GalleryScreenState();
}

class _GalleryScreenState extends State<GalleryScreen> {
  var image = Hive.box<ImageModel>('images');

  String? seimg;

  final ImagePicker imagePicker = ImagePicker();

  Future<void> _pickImage(ImageSource source) async {
    final picked = await imagePicker.pickImage(source: source);
    if (picked != null) {
      setState(() {
        setState(() {
          String img = picked.path;
          image.put(img.toString(), ImageModel(image: img));
        });
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pick and Display Image')), 
      body: Column(
        children: [
          Expanded(
            child: seimg == null
                ? Text('No Imge')
                : Image.file(File(
                    seimg!,
                  )),
          ),
          Spacer(),
          Expanded(
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: image.length,
              itemBuilder: (context, index) {
                var imageItem = image.getAt(index);
                
                return GestureDetector(
                  onDoubleTap: () {
                    setState(() {
                      image.deleteAt(index);
                      if (seimg == imageItem!.image) {
                        seimg =
                            null; 
                      }
                    });
                  },
                  onTap: () {
                    setState(() {
                      seimg = imageItem.image;
                    });
                  },
                  child: SizedBox(
                    width: 50,
                    height: 50,
                    child: Image.file(File(
                      imageItem!.image,
                    )),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton(
            onPressed: () {
              _pickImage(ImageSource.camera);
              setState(() {});
            },
            icon: const Icon(Icons.camera, size: 40),
          ),
          const SizedBox(width: 20),
          IconButton(
            onPressed: () => _pickImage(ImageSource.gallery),
            icon: const Icon(Icons.photo, size: 40),
          ),
        ],
      ),
    );
  }
}
