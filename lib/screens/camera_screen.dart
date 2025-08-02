import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:camera/camera.dart';
import '../main.dart';
import '../widgets/camera_controls.dart';
import '../widgets/camera_preview_widget.dart';
import 'photo_gallery_screen.dart';

class CameraScreen extends StatefulWidget {
  const CameraScreen({super.key});

  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen>
    with TickerProviderStateMixin {
  CameraController? _controller;
  bool _isCameraInitialized = false;
  final List<XFile> _capturedImages = [];
  bool _isCapturing = false;
  Offset? _focusPoint;
  AnimationController? _focusAnimationController;
  Animation<double>? _focusAnimation;

  @override
  void initState() {
    super.initState();
    _initializeCamera();
    _focusAnimationController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _focusAnimation = Tween<double>(begin: 1.0, end: 0.5).animate(
      CurvedAnimation(
        parent: _focusAnimationController!,
        curve: Curves.easeInOut,
      ),
    );
  }

  Future<void> _initializeCamera() async {
    if (cameras.isNotEmpty) {
      _controller = CameraController(cameras[0], ResolutionPreset.high);

      try {
        await _controller!.initialize();
        setState(() {
          _isCameraInitialized = true;
        });
      } catch (e) {
        debugPrint('Error initializing camera: $e');
      }
    }
  }

  Future<void> _onTapToFocus(TapDownDetails details) async {
    if (_controller == null || !_controller!.value.isInitialized) return;

    try {
      final RenderBox renderBox = context.findRenderObject() as RenderBox;
      final Offset localPosition = renderBox.globalToLocal(
        details.globalPosition,
      );
      final Size size = renderBox.size;

      // Convert tap position to camera coordinates (0.0 to 1.0)
      final double x = localPosition.dx / size.width;
      final double y = localPosition.dy / size.height;

      // Set focus and exposure point
      await _controller!.setFocusPoint(Offset(x, y));
      await _controller!.setExposurePoint(Offset(x, y));

      // Show focus indicator
      _showFocusIndicator(localPosition);
    } catch (e) {
      debugPrint('Error setting focus: $e');
    }
  }

  void _showFocusIndicator(Offset position) {
    setState(() {
      _focusPoint = position;
    });

    // Provide haptic feedback
    HapticFeedback.lightImpact();

    _focusAnimationController!.forward().then((_) {
      _focusAnimationController!.reverse().then((_) {
        setState(() {
          _focusPoint = null;
        });
      });
    });
  }

  Future<void> _takePicture() async {
    if (_controller == null || !_controller!.value.isInitialized) return;

    setState(() {
      _isCapturing = true;
    });

    try {
      final XFile image = await _controller!.takePicture();
      setState(() {
        _capturedImages.add(image);
        _isCapturing = false;
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Photo ${_capturedImages.length} captured!'),
            duration: const Duration(seconds: 1),
          ),
        );
      }
    } catch (e) {
      setState(() {
        _isCapturing = false;
      });
      debugPrint('Error taking picture: $e');
    }
  }

  void _clearPhotos() {
    setState(() {
      _capturedImages.clear();
    });
  }

  void _viewPhotos() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PhotoGalleryScreen(images: _capturedImages),
      ),
    );
  }

  @override
  void dispose() {
    _controller?.dispose();
    _focusAnimationController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.black.withValues(alpha: 0.1),
        elevation: 0,
        foregroundColor: Colors.white,
        actions: [
          if (_capturedImages.isNotEmpty)
            IconButton(
              icon: Badge(
                label: Text('${_capturedImages.length}'),
                child: const Icon(Icons.photo_library, size: 28),
              ),
              onPressed: _viewPhotos,
            ),
        ],
      ),
      body: _isCameraInitialized
          ? Stack(
              children: [
                // Full screen camera preview with tap-to-focus
                Positioned.fill(
                  child: GestureDetector(
                    onTapDown: _onTapToFocus,
                    child: CameraPreviewWidget(controller: _controller!),
                  ),
                ),
                // Focus indicator
                if (_focusPoint != null && _focusAnimation != null)
                  Positioned(
                    left: _focusPoint!.dx - 30,
                    top: _focusPoint!.dy - 30,
                    child: AnimatedBuilder(
                      animation: _focusAnimation!,
                      builder: (context, child) {
                        return Container(
                          width: 60,
                          height: 60,
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Colors.white.withValues(
                                alpha: _focusAnimation!.value,
                              ),
                              width: 2,
                            ),
                            borderRadius: BorderRadius.circular(30),
                          ),
                        );
                      },
                    ),
                  ),
                // Camera controls overlay at bottom
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: CameraControls(
                    capturedImagesCount: _capturedImages.length,
                    isCapturing: _isCapturing,
                    onTakePicture: _takePicture,
                    onViewPhotos: _viewPhotos,
                    onClearPhotos: _clearPhotos,
                  ),
                ),
              ],
            )
          : const Center(child: CircularProgressIndicator()),
    );
  }
}
