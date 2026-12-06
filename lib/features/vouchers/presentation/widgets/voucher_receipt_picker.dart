import 'package:image_picker/image_picker.dart';

import 'package:bnood/core/media/app_media_picker.dart';
import 'package:bnood/l10n/app_localizations.dart';

export 'package:bnood/core/media/app_media_picker.dart'
    show AppMediaPickException, AppMediaPicker;

/// Voucher receipt sources via shared [AppMediaPicker].
class VoucherReceiptPicker {
  VoucherReceiptPicker({AppMediaPicker? picker})
    : _picker = picker ?? AppMediaPicker();

  final AppMediaPicker _picker;

  static void configureAndroidPhotoPicker() {
    AppMediaPicker.configureAndroidPhotoPicker();
  }

  Future<XFile?> pickCamera({int imageQuality = 85}) =>
      _picker.pickCamera(imageQuality: imageQuality);

  Future<List<XFile>> pickGallery({int imageQuality = 85}) =>
      _picker.pickGallery(imageQuality: imageQuality);

  Future<List<XFile>> recoverLostData() => _picker.recoverLostData();
}

typedef VoucherReceiptPickException = AppMediaPickException;

String voucherReceiptPickUserMessage(
  AppLocalizations l10n,
  VoucherReceiptPickException error,
) {
  return switch (error.platform.code) {
    'camera_access_denied' => l10n.voucherReceiptCameraDenied,
    'camera_access_restricted' => l10n.voucherReceiptCameraRestricted,
    'photo_access_denied' => l10n.voucherReceiptGalleryDenied,
    'photo_access_restricted' => l10n.voucherReceiptGalleryRestricted,
    _ => l10n.voucherReceiptAttachFailed,
  };
}