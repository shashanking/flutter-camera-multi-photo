import 'package:flutter/material.dart';

class CameraControls extends StatelessWidget {
  final int capturedImagesCount;
  final bool isCapturing;
  final VoidCallback onTakePicture;
  final VoidCallback onViewPhotos;
  final VoidCallback onClearPhotos;

  const CameraControls({
    super.key,
    required this.capturedImagesCount,
    required this.isCapturing,
    required this.onTakePicture,
    required this.onViewPhotos,
    required this.onClearPhotos,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.transparent,
      padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
      child: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            if (capturedImagesCount > 0) _buildClearPhotosButton(),
            _buildTakePhotoButton(),
            if (capturedImagesCount > 0) _buildViewPhotosButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildTakePhotoButton() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.2),
        shape: BoxShape.circle,
      ),
      child: IconButton(
        onPressed: isCapturing ? null : onTakePicture,
        icon: isCapturing
            ? const SizedBox(
                width: 32,
                height: 32,
                child: CircularProgressIndicator(
                  strokeWidth: 3,
                  color: Colors.white,
                ),
              )
            : const Icon(Icons.camera_alt, size: 36, color: Colors.white),
        iconSize: 36,
        padding: const EdgeInsets.all(16),
      ),
    );
  }

  Widget _buildViewPhotosButton() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.green.withValues(alpha: 0.8),
        shape: BoxShape.circle,
      ),
      child: Stack(
        children: [
          IconButton(
            onPressed: onViewPhotos,
            icon: const Icon(
              Icons.photo_library,
              size: 32,
              color: Colors.white,
            ),
            iconSize: 32,
            padding: const EdgeInsets.all(12),
          ),
          if (capturedImagesCount > 0)
            Positioned(
              right: 0,
              top: 0,
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                  color: Colors.red,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  '$capturedImagesCount',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildClearPhotosButton() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.red.withValues(alpha: 0.8),
        shape: BoxShape.circle,
      ),
      child: IconButton(
        onPressed: onClearPhotos,
        icon: const Icon(Icons.delete, size: 32, color: Colors.white),
        iconSize: 32,
        padding: const EdgeInsets.all(12),
      ),
    );
  }
}
