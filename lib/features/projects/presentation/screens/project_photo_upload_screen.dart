import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../../../../core/media/app_media_project_photo_upload.dart';
import '../../../../core/services/config/extensions/text_style_extensions.dart';
import '../../../../core/services/config/theme/app_colors.dart';
import '../../../../core/services/config/theme/app_motion.dart';
import '../../../../core/services/config/theme/app_size.dart';
import '../../../../core/ui/layout/app_form_route_canvas.dart';
import '../../../../core/ui/widgets/app_decision.dart'
    show AppDecision, OverlayAnswer;
import '../../../../core/ui/widgets/app_pressable.dart';
import '../../../../core/ui/widgets/custom_app_bar.dart';
import '../../../../core/ui/widgets/dashed_border_frame.dart';
import '../../../../core/ui/widgets/entity_picker_load_page.dart';
import '../../../../core/ui/widgets/media_attach_source_sheet.dart';
import '../../../../core/ui/widgets/overlay_form_presentation.dart';
import '../../../../core/ui/widgets/sheet_keyboard_back_scope.dart';
import '../../../../core/ui/widgets/app_toaster.dart';
import '../../../../core/ui/widgets/toast/app_tone.dart';
import '../../../../core/ui/widgets/buttons/app_button.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../home/presentation/widgets/home_foundation_scope.dart';
import '../../../items/data/items_providers.dart';
import '../../../items/data/items_repository.dart';
import '../../../vouchers/presentation/actions/voucher_camera_pick_route.dart';
import '../../../vouchers/presentation/models/voucher_picker_resolution.dart';
import '../../../vouchers/presentation/screens/voucher_item_create_page.dart';
import '../../../vouchers/presentation/widgets/voucher_picker_cards.dart';
import '../../../vouchers/presentation/widgets/voucher_receipt_picker.dart';
import '../../../vouchers/presentation/widgets/voucher_selector_field.dart';

class ProjectPhotoUploadScreen extends ConsumerStatefulWidget {
  const ProjectPhotoUploadScreen({
    super.key,
    required this.projectId,
  });

  static const path = '/projects/:projectId/photos/upload';

  final String projectId;

  @override
  ConsumerState<ProjectPhotoUploadScreen> createState() =>
      _ProjectPhotoUploadScreenState();
}

class _ProjectPhotoUploadScreenState
    extends ConsumerState<ProjectPhotoUploadScreen> {
  final _formKey = GlobalKey<FormState>();
  final _picker = AppMediaPicker();
  final _receiptPicker = VoucherReceiptPicker();

  String? _itemId;
  String? _itemLabel;
  String? _stage;
  final _localPaths = <String>[];
  String? _itemError;
  String? _photosError;
  bool _attemptedSubmit = false;
  bool _uploading = false;
  String? _uploadError;

  static const _stageNone = '';

  bool get _hasDraft =>
      _itemId != null || _localPaths.isNotEmpty || _stage != null;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return AppFormRouteCanvas(
      child: HomeFoundationScope(
        child: PopScope(
          canPop: false,
          onPopInvokedWithResult: (didPop, result) async {
            if (didPop) return;
            if (SheetKeyboardBackScope.shouldDeferPopForKeyboard(context)) {
              FocusManager.instance.primaryFocus?.unfocus();
              return;
            }
            await _handleBack(l10n);
          },
          child: Scaffold(
            appBar: CustomAppBar(
              title: l10n.projectDetailUploadPhotos,
              leading: BackButton(onPressed: () => _handleBack(l10n)),
            ),
            body: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(
                      AppSize.screenPadding,
                      AppSize.spaceSM,
                      AppSize.screenPadding,
                      AppSize.spaceLG,
                    ),
                    child: Form(
                      key: _formKey,
                      autovalidateMode: _attemptedSubmit
                          ? AutovalidateMode.onUserInteraction
                          : AutovalidateMode.disabled,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        spacing: AppSize.spaceLG,
                        children: [
                          VoucherSelectorField(
                            label: l10n.item,
                            value: _itemLabel,
                            placeholder: l10n.voucherSelectItem,
                            enabled: !_uploading,
                            onTap: _pickItem,
                            errorMessage: _itemError,
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            spacing: AppSize.spaceSM,
                            children: [
                              Text(
                                l10n.projectPhotosStageLabel,
                                style: context.text.body.semiBold,
                              ),
                              _ProjectPhotoStageSelector(
                                selected: _stage ?? _stageNone,
                                enabled: !_uploading,
                                onChanged: (value) => setState(() {
                                  _stage = value == _stageNone ? null : value;
                                }),
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            spacing: AppSize.spaceSM,
                            children: [
                              Text(
                                l10n.projectPhotosSectionTitle,
                                style: context.text.body.semiBold,
                              ),
                              if (_photosError != null)
                                Text(
                                  _photosError!,
                                  style: context.text.caption.copyWith(
                                    color: context.colors.error,
                                  ),
                                ),
                              if (_localPaths.isNotEmpty) _photoThumbnailGrid(),
                              AppPressable(
                                onPressed:
                                    _uploading ? null : _openAttachChooser,
                                child: DashedBorderFrame(
                                  color: context.colors.outline,
                                  radius: AppSize.radius,
                                  padding: const EdgeInsets.symmetric(
                                    vertical: AppSize.spaceLG,
                                    horizontal: AppSize.spaceMD,
                                  ),
                                  child: Column(
                                    spacing: AppSize.spaceSM,
                                    children: [
                                      Icon(
                                        Icons.cloud_upload_outlined,
                                        color: context.colors.primary,
                                        size: 28,
                                      ),
                                      Text(
                                        l10n.projectPhotosAttachUploadPrompt,
                                        style: context.text.caption.copyWith(
                                          color: context.colors.onSurfaceMuted,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                          if (_uploadError != null)
                            Text(
                              _uploadError!,
                              style: context.text.caption.copyWith(
                                color: context.colors.error,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
                DecoratedBox(
                  decoration: BoxDecoration(
                    border: Border(top: BorderSide(color: context.colors.outline)),
                    color: context.colors.surface,
                  ),
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(
                      AppSize.screenPadding,
                      AppSize.spaceMD,
                      AppSize.screenPadding,
                      AppSize.spaceMD + MediaQuery.viewPaddingOf(context).bottom,
                    ),
                    child: AppButton.primary(
                      text: l10n.projectPhotosSubmitUpload,
                      isLoading: _uploading,
                      onPressed: _uploading ? null : _submitUpload,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _photoThumbnailGrid() {
    return Wrap(
      spacing: AppSize.spaceSM,
      runSpacing: AppSize.spaceSM,
      children: [
        for (var i = 0; i < _localPaths.length; i++)
          _PhotoThumb(
            path: _localPaths[i],
            onRemove: _uploading ? null : () => _removeAt(i),
            onTap: () => _previewAt(i),
          ),
      ],
    );
  }

  Future<void> _handleBack(AppLocalizations l10n) async {
    if (!_hasDraft) {
      if (mounted) context.pop(false);
      return;
    }
    final answer = await AppDecision.show(
      context,
      title: l10n.projectPhotoUploadDiscardTitle,
      description: l10n.projectPhotoUploadDiscardDescription,
      confirmLabel: l10n.discard,
      cancelLabel: l10n.cancel,
      tone: AppTone.danger,
    );
    if (answer != OverlayAnswer.confirmed || !mounted) return;
    context.pop(false);
  }

  Future<void> _pickItem() async {
    final l10n = AppLocalizations.of(context);
    final picked = await Navigator.of(context).push<String>(
      MaterialPageRoute(
        builder: (_) => EntityPickerLoadPage(
          title: l10n.item,
          presentation: OverlayFormPresentation.fullScreen,
          selectedId: _itemId,
          onCreateRoute: () => const VoucherItemCreatePage(),
          load: () async {
            final catalogItems = await fetchAllCatalogItems(
              ref.read(itemsRepositoryProvider),
              status: ItemCatalogListStatus.active,
            );
            final items = catalogItems
                .map(
                  (i) => (
                    id: i.id,
                    name: i.name,
                    colorKey: i.colorKey,
                    iconKey: i.iconKey,
                  ),
                )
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
      _itemError = null;
    });
  }

  Future<void> _openAttachChooser() async {
    final l10n = AppLocalizations.of(context);
    final choice = await showMediaAttachSourceSheet(
      context,
      copy: MediaAttachSourceCopy(
        title: l10n.projectPhotosAttachSourceTitle,
        cameraLabel: l10n.voucherAttachCamera,
        galleryLabel: l10n.voucherAttachGallery,
        cameraSubtitle: l10n.projectPhotosAttachCameraSubtitle,
        gallerySubtitle: l10n.voucherAttachGallerySubtitle,
      ),
    );
    if (!mounted || choice == null) return;
    switch (choice) {
      case MediaAttachSource.camera:
        await _attachFromCamera();
      case MediaAttachSource.gallery:
        await _attachFromGallery();
    }
  }

  Future<void> _attachFromCamera() async {
    final l10n = AppLocalizations.of(context);
    try {
      final result = await Navigator.of(context).push<VoucherCameraPickResult>(
        PageRouteBuilder(
          opaque: false,
          barrierColor: Colors.transparent,
          pageBuilder: (context, animation, secondaryAnimation) =>
              VoucherCameraPickRoute(picker: _receiptPicker),
        ),
      );
      if (result == null || !mounted) return;
      if (result.error != null) {
        AppToaster.show(
          voucherReceiptPickUserMessage(l10n, result.error!),
          kind: ToastKind.warning,
        );
        return;
      }
      final file = result.file;
      if (file == null) return;
      final saved = await _persistPick(file.path);
      if (saved != null) _appendPaths([saved]);
    } catch (_) {
      if (!mounted) return;
      AppToaster.show(l10n.voucherReceiptAttachFailed, kind: ToastKind.warning);
    }
  }

  Future<void> _attachFromGallery() async {
    final l10n = AppLocalizations.of(context);
    try {
      final files = await _picker.pickGallery();
      if (files.isEmpty || !mounted) return;
      final saved = <String>[];
      for (final file in files) {
        final path = await _persistPick(file.path);
        if (path != null) saved.add(path);
      }
      if (saved.isNotEmpty) _appendPaths(saved);
    } on VoucherReceiptPickException catch (e) {
      if (!mounted) return;
      AppToaster.show(
        voucherReceiptPickUserMessage(l10n, e),
        kind: ToastKind.warning,
      );
    } catch (_) {
      if (!mounted) return;
      AppToaster.show(l10n.voucherReceiptAttachFailed, kind: ToastKind.warning);
    }
  }

  Future<String?> _persistPick(String sourcePath) async {
    final docs = await getApplicationDocumentsDirectory();
    final dir = Directory(p.join(docs.path, 'project_photos'));
    if (!await dir.exists()) await dir.create(recursive: true);
    final name =
        '${DateTime.now().microsecondsSinceEpoch}${p.extension(sourcePath)}';
    final saved = await File(sourcePath).copy(p.join(dir.path, name));
    return saved.path;
  }

  void _appendPaths(List<String> paths) {
    if (paths.isEmpty || !mounted) return;
    setState(() {
      _localPaths.addAll(paths);
      _photosError = null;
    });
  }

  void _removeAt(int index) {
    setState(() => _localPaths.removeAt(index));
  }

  void _previewAt(int index) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => Scaffold(
          appBar: const CustomAppBar(),
          body: Center(child: Image.file(File(_localPaths[index]))),
        ),
      ),
    );
  }

  bool _validate(AppLocalizations l10n) {
    var ok = true;
    if (_itemId == null) {
      _itemError = l10n.voucherSelectItem;
      ok = false;
    }
    if (_localPaths.isEmpty) {
      _photosError = l10n.projectPhotosAttachUploadPrompt;
      ok = false;
    }
    setState(() => _attemptedSubmit = true);
    return ok;
  }

  Future<void> _submitUpload() async {
    final l10n = AppLocalizations.of(context);
    if (!_validate(l10n)) return;

    setState(() {
      _uploading = true;
      _uploadError = null;
    });

    final uploader = AppMediaProjectPhotoUpload();
    try {
      for (var i = 0; i < _localPaths.length; i++) {
        await uploader.uploadFile(
          projectId: widget.projectId,
          itemId: _itemId!,
          sourcePath: _localPaths[i],
          stage: _stage,
        );
      }
      if (mounted) context.pop(true);
    } catch (e, st) {
      if (kDebugMode) {
        debugPrint('ProjectPhotoUpload failed: $e\n$st');
      }
      if (mounted) {
        setState(() {
          _uploadError = l10n.projectPhotosUploadFailed;
          _uploading = false;
        });
      }
    } finally {
      uploader.close();
    }
  }
}

class _PhotoThumb extends StatelessWidget {
  const _PhotoThumb({
    required this.path,
    required this.onRemove,
    required this.onTap,
  });

  final String path;
  final VoidCallback? onRemove;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    const size = 96.0;
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        fit: StackFit.expand,
        children: [
          AppPressable(
            onPressed: onTap,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(AppSize.radiusSM),
              child: Image.file(File(path), fit: BoxFit.cover),
            ),
          ),
          if (onRemove != null)
            PositionedDirectional(
              top: 4,
              end: 4,
              child: Material(
                color: context.colors.surface.withValues(alpha: 0.92),
                shape: const CircleBorder(),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: onRemove,
                  child: Padding(
                    padding: const EdgeInsets.all(2),
                    child: Icon(
                      Icons.close,
                      size: 18,
                      color: context.colors.onSurface,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _ProjectPhotoStageSelector extends StatelessWidget {
  const _ProjectPhotoStageSelector({
    required this.selected,
    required this.onChanged,
    this.enabled = true,
  });

  final String selected;
  final ValueChanged<String> onChanged;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final options = <(String, String)>[
      (_ProjectPhotoUploadScreenState._stageNone, l10n.projectPhotosStageNone),
      ('before', l10n.projectPhotoStageBefore),
      ('during', l10n.projectPhotoStageDuring),
      ('after', l10n.projectPhotoStageAfter),
    ];

    return Column(
      spacing: AppSize.spaceSM,
      children: [
        for (var row = 0; row < 2; row++)
          Row(
            children: [
              for (var col = 0; col < 2; col++) ...[
                if (col > 0) const SizedBox(width: AppSize.spaceSM),
                Expanded(
                  child: _stageSlot(
                    context,
                    options[row * 2 + col].$1,
                    options[row * 2 + col].$2,
                  ),
                ),
              ],
            ],
          ),
      ],
    );
  }

  Widget _stageSlot(BuildContext context, String value, String label) {
    final colors = context.colors;
    final isSelected = selected == value;
    return AppPressable(
      onPressed: enabled ? () => onChanged(value) : null,
      child: AnimatedContainer(
        duration: AppMotion.fast,
        height: AppSize.fieldHeight,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppSize.radiusMD),
          border: Border.all(
            color: isSelected ? colors.primary : colors.outline,
          ),
          color: isSelected ? colors.primaryTint : colors.surface,
        ),
        child: Text(
          label,
          style: context.text.body.semiBold.setColor(
            isSelected ? colors.primaryDark : colors.onSurfaceMuted,
          ),
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }
}