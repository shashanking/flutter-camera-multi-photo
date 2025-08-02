# Multi Photo Camera App

A Flutter app that allows users to take multiple photos in sequence, perfect for
capturing different angles of objects like cars.

lib/ ├── main.dart # App entry point ├── screens/ │ ├── camera_screen.dart #
Main camera interface with tap-to-focus │ ├── photo_gallery_screen.dart # Photo
gallery view │ └── full_screen_image_view.dart # Individual photo viewer └──
widgets/ ├── camera_preview_widget.dart # Full screen camera preview component
├── camera_controls.dart # Circular icon-only camera controls └──
photo_grid.dart # Photo grid layout

````
## Platform-Specific Configurations

### Android Configuration

- **SDK Version**: Updated to Android SDK 36 (required by camera plugin)
- **NDK Version**: Updated to Android NDK 27.0.12077973 (required by camera
  plugin)
- **Permissions Added**:
  - `android.permission.CAMERA` - Camera access
  - `android.permission.WRITE_EXTERNAL_STORAGE` - Photo storage
  - `android.permission.READ_EXTERNAL_STORAGE` - Photo access
- **Build Configuration**: Modified `android/app/build.gradle.kts`

### iOS Configuration

- **Permissions Added to Info.plist**:
  - `NSCameraUsageDescription` - "This app needs access to camera to take
    multiple photos"
  - `NSPhotoLibraryUsageDescription` - "This app needs access to photo library
    to save captured images"
- **File Modified**: `ios/Runner/Info.plist`

## Dependencies

```yaml
dependencies:
    flutter:
        sdk: flutter
    camera: ^0.10.5+9 # Camera functionality
    path_provider: ^2.1.1 # File path management
    path: ^1.8.3 # Path utilities
````
