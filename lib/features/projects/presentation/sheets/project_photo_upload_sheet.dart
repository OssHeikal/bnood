import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/media/app_media_picker.dart';
import '../../../../core/media/app_media_project_photo_upload.dart';
import '../../../../core/services/config/extensions/num_extensions.dart';
import '../../../../core/services/config/theme/app_colors.dart';
import '../../../../core/services/config/theme/app_size.dart';
import '../../../../core/ui/widgets/buttons/app_button.dart';
import '../../../../core/ui/widgets/custom_bottom_sheet.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../items/data/items_providers.dart';
import '../../../items/data/item_api_record.dart';

Future<bool?> showProjectPhotoUploadSheet({
  required BuildContext context,
  required String projectId,
}) {
  return CustomBottomSheet.show<bool>(
    context: context,
    title: AppLocalizations.of(context).projectDetailUploadPhotos,
    builder: (context) => ProjectPhotoUploadSheetBody(projectId: projectId),
  );
}

class ProjectPhotoUploadSheetBody extends ConsumerStatefulWidget {
  const ProjectPhotoUploadSheetBody({super.key, required this.projectId});

  final String projectId;

  @override
  ConsumerState<ProjectPhotoUploadSheetBody> createState() =>
      _ProjectPhotoUploadSheetBodyState();
}

class _ProjectPhotoUploadSheetBodyState
    extends ConsumerState<ProjectPhotoUploadSheetBody> {
  final _picker = AppMediaPicker();
  String? _itemId;
  String? _stage;
  bool _uploading = false;
  double _progress = 0;
  String? _error;
  List<CatalogItem> _items = const [];
  bool _itemsLoading = true;

  @override
  void initState() {
    super.initState();
    _loadItems();
  }

  Future<void> _loadItems() async {
    try {
      final page = await ref
          .read(itemsRepositoryProvider)
          .listItems(perPage: 100);
      if (mounted) {
        setState(() {
          _items = page.items;
          _itemsLoading = false;
        });
      }
    } catch (_) {
      if (mounted) setState(() => _itemsLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.colors;
    final text = context.text;

    if (_itemsLoading) {
      return const Padding(
        padding: EdgeInsets.all(AppSize.spaceXL),
        child: Center(child: CircularProgressIndicator()),
      );
    }

    return Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSize.spaceMD,
            0,
            AppSize.spaceMD,
            AppSize.spaceMD,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(l10n.projectPhotosPickItemLabel, style: text.label),
              AppSize.spaceSM.gap,
              DropdownButtonFormField<String>(
                value: _itemId,
                decoration: InputDecoration(
                  hintText: l10n.projectPhotosPickItemHint,
                ),
                items: [
                  for (final item in _items)
                    DropdownMenuItem(value: item.id, child: Text(item.name)),
                ],
                onChanged: _uploading
                    ? null
                    : (v) => setState(() => _itemId = v),
              ),
              AppSize.spaceMD.gap,
              Text(l10n.projectPhotosStageLabel, style: text.label),
              AppSize.spaceSM.gap,
              Wrap(
                spacing: AppSize.spaceSM,
                children: [
                  for (final entry in [
                    (null, l10n.projectPhotosStageNone),
                    ('before', l10n.projectPhotoStageBefore),
                    ('during', l10n.projectPhotoStageDuring),
                    ('after', l10n.projectPhotoStageAfter),
                  ])
                    ChoiceChip(
                      label: Text(entry.$2),
                      selected: _stage == entry.$1,
                      onSelected: _uploading
                          ? null
                          : (_) => setState(() => _stage = entry.$1),
                    ),
                ],
              ),
              if (_uploading) ...[
                AppSize.spaceMD.gap,
                LinearProgressIndicator(value: _progress > 0 ? _progress : null),
              ],
              if (_error != null) ...[
                AppSize.spaceSM.gap,
                Text(
                  _error!,
                  style: text.caption.copyWith(color: colors.error),
                ),
              ],
              AppSize.spaceLG.gap,
              Row(
                children: [
                  Expanded(
                    child: AppButton(
                      text: l10n.voucherAttachCamera,
                      icon: Icons.photo_camera_outlined,
                      onPressed: _uploading || _itemId == null
                          ? null
                          : () => _pickCamera(l10n),
                    ),
                  ),
                  AppSize.spaceSM.gap,
                  Expanded(
                    child: AppButton.primary(
                      text: l10n.voucherAttachGallery,
                      icon: Icons.photo_library_outlined,
                      onPressed: _uploading || _itemId == null
                          ? null
                          : () => _pickGallery(l10n),
                    ),
                  ),
                ],
              ),
            ],
          ),
    );
  }

  Future<void> _pickCamera(AppLocalizations l10n) async {
    final shot = await _picker.pickCamera();
    if (shot == null || !mounted) return;
    await _uploadPaths(l10n, [shot.path]);
  }

  Future<void> _pickGallery(AppLocalizations l10n) async {
    final shots = await _picker.pickGallery();
    if (shots.isEmpty || !mounted) return;
    await _uploadPaths(l10n, shots.map((f) => f.path).toList());
  }

  Future<void> _uploadPaths(AppLocalizations l10n, List<String> paths) async {
    setState(() {
      _uploading = true;
      _progress = 0;
      _error = null;
    });

    final uploader = AppMediaProjectPhotoUpload();
    try {
      for (var i = 0; i < paths.length; i++) {
        await uploader.uploadFile(
          projectId: widget.projectId,
          itemId: _itemId!,
          sourcePath: paths[i],
          stage: _stage,
          onProgress: (fileIndex, fileCount, fraction) {
            if (!mounted) return;
            setState(() {
              _progress = (i + fraction) / paths.length;
            });
          },
        );
      }
      if (mounted) Navigator.of(context, rootNavigator: true).pop(true);
    } catch (_) {
      if (mounted) {
        setState(() {
          _error = l10n.projectPhotosUploadFailed;
          _uploading = false;
        });
      }
    } finally {
      uploader.close();
    }
  }
}