import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:image_picker_android/image_picker_android.dart';
import 'package:image_picker_platform_interface/image_picker_platform_interface.dart';

/// Camera / gallery picking for product media (receipts, library, logos).
class AppMediaPicker {
  AppMediaPicker({ImagePicker? picker}) : _picker = picker ?? ImagePicker();

  final ImagePicker _picker;
  static var _androidPhotoPickerConfigured = false;

  static void configureAndroidPhotoPicker() {
    if (_androidPhotoPickerConfigured) {
      return;
    }
    final impl = ImagePickerPlatform.instance;
    if (impl is ImagePickerAndroid) {
      impl.useAndroidPhotoPicker = true;
    }
    _androidPhotoPickerConfigured = true;
  }

  Future<XFile?> pickCamera({int imageQuality = 85}) async {
    try {
      return await _picker.pickImage(
        source: ImageSource.camera,
        imageQuality: imageQuality,
        requestFullMetadata: false,
      );
    } on PlatformException catch (e) {
      throw AppMediaPickException(e);
    }
  }

  Future<List<XFile>> pickGallery({int imageQuality = 85}) async {
    configureAndroidPhotoPicker();
    try {
      return await _picker.pickMultiImage(
        imageQuality: imageQuality,
        requestFullMetadata: false,
      );
    } on PlatformException catch (e) {
      throw AppMediaPickException(e);
    }
  }

  Future<XFile?> pickSingleGallery({int imageQuality = 85}) async {
    configureAndroidPhotoPicker();
    try {
      return await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: imageQuality,
        requestFullMetadata: false,
      );
    } on PlatformException catch (e) {
      throw AppMediaPickException(e);
    }
  }

  Future<List<XFile>> recoverLostData() async {
    final response = await _picker.retrieveLostData();
    if (response.isEmpty) {
      return const [];
    }
    if (response.exception != null) {
      throw AppMediaPickException(response.exception!);
    }
    return response.files ?? const [];
  }
}

class AppMediaPickException implements Exception {
  AppMediaPickException(this.platform);

  final PlatformException platform;

  @override
  String toString() => 'AppMediaPickException(${platform.code})';
}