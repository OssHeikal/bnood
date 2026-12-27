import 'package:flutter/material.dart';
import 'package:bnood/l10n/app_localizations.dart';

import '../../../../core/ui/widgets/media_attach_source_sheet.dart';

/// Voucher receipt attach source picker (camera / gallery).
typedef VoucherReceiptSource = MediaAttachSource;

Future<VoucherReceiptSource?> showVoucherReceiptSourceSheet(
  BuildContext context,
) {
  final l10n = AppLocalizations.of(context);
  return showMediaAttachSourceSheet(
    context,
    copy: MediaAttachSourceCopy(
      title: l10n.voucherAttachSourceTitle,
      cameraLabel: l10n.voucherAttachCamera,
      galleryLabel: l10n.voucherAttachGallery,
      cameraSubtitle: l10n.voucherAttachCameraSubtitle,
      gallerySubtitle: l10n.voucherAttachGallerySubtitle,
    ),
  );
}