import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/media/app_media_picker.dart';
import '../../../../core/media/app_media_project_photo_upload.dart';
import '../../../../core/services/config/extensions/num_extensions.dart';
import '../../../../core/services/config/theme/app_colors.dart';
import '../../../../core/services/config/theme/app_shape.dart';
import '../../../../core/services/config/theme/app_size.dart';
import '../../../../core/ui/widgets/app_pressable.dart';
import '../../../../core/ui/widgets/buttons/app_button.dart';
import '../../../../core/ui/widgets/custom_bottom_sheet.dart';
import '../../../../core/ui/widgets/entity_picker_load_page.dart';
import '../../../../core/ui/widgets/overlay_form_presentation.dart';
import '../../../../core/ui/widgets/sheet_drag_handle.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../items/data/items_providers.dart';
import '../../../items/data/items_repository.dart';
import '../../../vouchers/presentation/models/voucher_picker_resolution.dart';
import '../../../vouchers/presentation/screens/voucher_item_create_page.dart';
import '../../../vouchers/presentation/widgets/voucher_picker_cards.dart';
import '../../../vouchers/presentation/widgets/voucher_selector_field.dart';

Future<bool?> showProjectPhotoUploadSheet({required BuildContext context, required String projectId}) {
  return CustomBottomSheet.show<bool>(
    context: context,
    title: null,
    builder: (context) => ProjectPhotoUploadSheetBody(projectId: projectId),
  );
}

class ProjectPhotoUploadSheetBody extends ConsumerStatefulWidget {
  const ProjectPhotoUploadSheetBody({super.key, required this.projectId});

  final String projectId;

  @override
  ConsumerState<ProjectPhotoUploadSheetBody> createState() => _ProjectPhotoUploadSheetBodyState();
}

class _ProjectPhotoUploadSheetBodyState extends ConsumerState<ProjectPhotoUploadSheetBody> {
  final _picker = AppMediaPicker();
  String? _itemId;
  String? _itemLabel;
  String? _stage;
  bool _uploading = false;
  double _progress = 0;
  String? _error;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.colors;
    final text = context.text;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(AppSize.screenPadding, 0, AppSize.screenPadding, AppSize.spaceLG),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          const SheetDragHandle(),
          AppSize.spaceMD.gap,
          Text(l10n.projectDetailUploadPhotos, style: text.title),
          AppSize.spaceSM.gap,
          Text(l10n.projectPhotosStartUpload, style: text.body.copyWith(color: colors.onSurfaceMuted)),
          AppSize.spaceLG.gap,
          VoucherSelectorField(
            label: l10n.item,
            value: _itemLabel,
            placeholder: l10n.voucherSelectItem,
            enabled: !_uploading,
            onTap: _pickItem,
          ),
          AppSize.spaceMD.gap,
          Text(l10n.projectPhotosStageLabel, style: text.label),
          AppSize.spaceSM.gap,
          _StageChipRow(stage: _stage, enabled: !_uploading, onStageChanged: (value) => setState(() => _stage = value)),
          if (_uploading) ...[AppSize.spaceMD.gap, LinearProgressIndicator(value: _progress > 0 ? _progress : null)],
          if (_error != null) ...[
            AppSize.spaceSM.gap,
            Text(_error!, style: text.caption.copyWith(color: colors.error)),
          ],
          AppSize.spaceLG.gap,
          Row(
            children: [
              Expanded(
                child: AppButton(
                  text: l10n.voucherAttachCamera,
                  icon: Icons.photo_camera_outlined,
                  onPressed: _uploading || _itemId == null ? null : () => _pickCamera(l10n),
                ),
              ),
              AppSize.spaceSM.gap,
              Expanded(
                child: AppButton.primary(
                  text: l10n.voucherAttachGallery,
                  icon: Icons.photo_library_outlined,
                  onPressed: _uploading || _itemId == null ? null : () => _pickGallery(l10n),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _pickItem() async {
    final l10n = AppLocalizations.of(context);
    final picked = await Navigator.of(context).push<String>(
      MaterialPageRoute(
        builder: (_) => EntityPickerLoadPage(
          title: l10n.item,
          presentation: OverlayFormPresentation.inSheet,
          selectedId: _itemId,
          onCreateRoute: () => const VoucherItemCreatePage(),
          load: () async {
            final catalogItems = await fetchAllCatalogItems(
              ref.read(itemsRepositoryProvider),
              status: ItemCatalogListStatus.active,
            );
            final items = catalogItems
                .map((i) => (id: i.id, name: i.name, colorKey: i.colorKey, iconKey: i.iconKey))
                .toList();
            return EntityPickerLoadedBundle(
              entries: items.map((i) => (i.id, i.name)).toList(),
              tileBuilder: (ctx, id, selected, onSelect, showDivider) {
                final item = items.firstWhere((i) => i.id == id);
                return VoucherPickerItemCard(
                  name: item.name,
                  colorKey: item.colorKey,
                  iconName: item.iconKey,
                  selected: selected,
                  onTap: onSelect,
                  showDivider: showDivider,
                );
              },
            );
          },
        ),
      ),
    );
    if (picked == null || !mounted) return;
    final label = await resolveItemLabel(ref.read, picked);
    if (!mounted) return;
    setState(() {
      _itemId = picked;
      _itemLabel = label;
    });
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

class _StageChipRow extends StatelessWidget {
  const _StageChipRow({required this.stage, required this.enabled, required this.onStageChanged});

  final String? stage;
  final bool enabled;
  final ValueChanged<String?> onStageChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.colors;
    final text = context.text;
    final options = <(String?, String)>[
      (null, l10n.projectPhotosStageNone),
      ('before', l10n.projectPhotoStageBefore),
      ('during', l10n.projectPhotoStageDuring),
      ('after', l10n.projectPhotoStageAfter),
    ];

    return Wrap(
      spacing: AppSize.spaceSM,
      runSpacing: AppSize.spaceSM,
      children: [
        for (final option in options)
          Material(
            color: stage == option.$1 ? colors.primary : colors.surfaceSunken,
            shape: AppShape.superellipse(radius: AppSize.radiusSM),
            clipBehavior: Clip.antiAlias,
            child: AppPressable(
              onPressed: enabled ? () => onStageChanged(option.$1) : null,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSize.spaceMD, vertical: AppSize.spaceSM),
                child: Text(
                  option.$2,
                  style: text.bodyEmphasis.copyWith(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: stage == option.$1 ? colors.onPrimary : colors.onSurfaceMuted,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
