import 'package:flutter/material.dart';

import '../../services/config/extensions/num_extensions.dart';
import '../../services/config/theme/app_colors.dart';
import '../../services/config/theme/app_size.dart';
import 'app_card.dart';
import 'app_modal_sheet.dart';
import 'app_pressable.dart';
import 'sheet_drag_handle.dart';
import 'package:bnood/features/home/presentation/widgets/home_foundation_scope.dart';

enum MediaAttachSource { camera, gallery }

class MediaAttachSourceCopy {
  const MediaAttachSourceCopy({
    required this.title,
    required this.cameraLabel,
    required this.galleryLabel,
    required this.cameraSubtitle,
    required this.gallerySubtitle,
  });

  final String title;
  final String cameraLabel;
  final String galleryLabel;
  final String cameraSubtitle;
  final String gallerySubtitle;
}

Future<MediaAttachSource?> showMediaAttachSourceSheet(
  BuildContext context, {
  required MediaAttachSourceCopy copy,
}) {
  return AppModalSheet.show<MediaAttachSource>(
    context: context,
    body: HomeFoundationScope(
      child: MediaAttachSourceSheet(copy: copy),
    ),
  );
}

class MediaAttachSourceSheet extends StatelessWidget {
  const MediaAttachSourceSheet({super.key, required this.copy});

  final MediaAttachSourceCopy copy;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final text = context.text;

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSize.screenPadding,
        AppSize.spaceSM,
        AppSize.screenPadding,
        0,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SheetDragHandle(),
          AppSize.spaceMD.gap,
          Text(
            copy.title,
            style: text.title,
            textAlign: TextAlign.start,
          ),
          AppSize.spaceLG.gap,
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _AttachSourceTile(
                  icon: Icons.photo_camera_outlined,
                  label: copy.cameraLabel,
                  subtitle: copy.cameraSubtitle,
                  colors: colors,
                  text: text,
                  onTap: () =>
                      Navigator.of(context).pop(MediaAttachSource.camera),
                ),
              ),
              AppSize.spaceMD.gap,
              Expanded(
                child: _AttachSourceTile(
                  icon: Icons.photo_library_outlined,
                  label: copy.galleryLabel,
                  subtitle: copy.gallerySubtitle,
                  colors: colors,
                  text: text,
                  onTap: () =>
                      Navigator.of(context).pop(MediaAttachSource.gallery),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _AttachSourceTile extends StatelessWidget {
  const _AttachSourceTile({
    required this.icon,
    required this.label,
    required this.subtitle,
    required this.colors,
    required this.text,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final String subtitle;
  final AppColors colors;
  final AppText text;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label,
      child: AppPressable(
        onPressed: onTap,
        child: AppCard(
          padding: const EdgeInsets.all(AppSize.spaceMD),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: Container(
                  width: AppSize.hitMin,
                  height: AppSize.hitMin,
                  decoration: BoxDecoration(
                    color: colors.primaryTint,
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: Icon(
                    icon,
                    color: colors.primaryDark,
                    size: AppSize.icon,
                  ),
                ),
              ),
              AppSize.spaceMD.gap,
              Text(
                label,
                style: text.bodyEmphasis.copyWith(color: colors.onSurface),
                textAlign: TextAlign.start,
              ),
              AppSize.spaceXS.gap,
              Text(
                subtitle,
                style: text.caption.copyWith(color: colors.onSurfaceMuted),
                textAlign: TextAlign.start,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}