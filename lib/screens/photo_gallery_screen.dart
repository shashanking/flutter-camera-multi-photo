import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import '../widgets/photo_grid.dart';
import 'full_screen_image_view.dart';

class PhotoGalleryScreen extends StatelessWidget {
  final List<XFile> images;

  const PhotoGalleryScreen({super.key, required this.images});

  void _viewFullScreenImage(BuildContext context, String imagePath, int index) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => FullScreenImageView(
          imagePath: imagePath,
          imageIndex: index + 1,
          totalImages: images.length,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Captured Photos (${images.length})'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: images.isEmpty
          ? const Center(
              child: Text(
                'No photos captured yet',
                style: TextStyle(fontSize: 18),
              ),
            )
          : PhotoGrid(
              images: images,
              onImageTap: (imagePath, index) =>
                  _viewFullScreenImage(context, imagePath, index),
            ),
    );
  }
}
