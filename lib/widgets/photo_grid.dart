import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'dart:io';

class PhotoGrid extends StatelessWidget {
  final List<XFile> images;
  final Function(String imagePath, int index) onImageTap;

  const PhotoGrid({super.key, required this.images, required this.onImageTap});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(8),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
      ),
      itemCount: images.length,
      itemBuilder: (context, index) {
        return GestureDetector(
          onTap: () => onImageTap(images[index].path, index),
          child: Card(
            elevation: 4,
            child: Column(
              children: [
                Expanded(
                  child: Image.file(
                    File(images[index].path),
                    fit: BoxFit.cover,
                    width: double.infinity,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    'Photo ${index + 1}',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
