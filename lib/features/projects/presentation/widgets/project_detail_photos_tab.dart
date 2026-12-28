import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/domain/formatting/display_digits.dart';
import '../../../../core/media/app_media_upload_url.dart';
import '../../../../core/services/config/extensions/num_extensions.dart';
import '../../../../core/services/config/theme/app_colors.dart';
import '../../../../core/services/config/theme/app_shape.dart';
import '../../../../core/services/config/theme/app_size.dart';
import '../../../../core/ui/widgets/app_fallback.dart';
import '../../../../core/ui/widgets/skeleton/async_value_body.dart';
import '../../../../core/ui/widgets/buttons/app_button.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/project_photo_models.dart';
import '../../domain/project_photo_stage.dart';
import '../../../items/data/items_providers.dart';
import '../../../items/data/items_repository.dart';
import '../providers/project_photos_provider.dart';
import '../screens/project_photo_viewer_screen.dart';
import 'project_photos_filter_bar.dart';
import 'project_photos_filter_sheets.dart';

class ProjectDetailPhotosTab extends ConsumerStatefulWidget {
  const ProjectDetailPhotosTab({
    super.key,
    required this.projectId,
    required this.canView,
    this.canManage = true,
    this.onUpload,
    this.showInlineUpload = false,
  });

  final String projectId;
  final bool canView;
  final bool canManage;
  final VoidCallback? onUpload;
  final bool showInlineUpload;

  @override
  ConsumerState<ProjectDetailPhotosTab> createState() =>
      _ProjectDetailPhotosTabState();
}

class _ProjectDetailPhotosTabState extends ConsumerState<ProjectDetailPhotosTab> {
  String? _itemFilter;
  String? _itemFilterName;
  String? _stageFilter;
  final _selected = <String>{};
  bool _selectionMode = false;

  ProjectPhotosQuery get _query => (
        projectId: widget.projectId,
        itemId: _itemFilter,
        stage: _stageFilter,
      );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    if (!widget.canView) {
      return AppFallback.section(
        icon: Icons.lock_outline,
        title: l10n.projectPhotosNoPermissionTitle,
        description: l10n.projectPhotosNoPermissionDescription,
      );
    }

    final photos = ref.watch(projectPhotosProvider(_query));

    return AsyncValueBody(
      value: photos,
      loadingPlaceholder: const Center(child: CircularProgressIndicator()),
      error: (e, _) => AppFallback.section(
        icon: Icons.error_outline,
        title: l10n.clientDetailLoadErrorTitle,
        description: e.toString(),
        actions: [
          AppFallbackAction(
            label: l10n.retry,
            role: AppFallbackActionRole.tertiary,
            onPressed: () => ref.invalidate(projectPhotosProvider(_query)),
          ),
        ],
      ),
      data: (page) => _body(context, l10n, page),
    );
  }

  Widget _body(
    BuildContext context,
    AppLocalizations l10n,
    ProjectPhotosPage page,
  ) {
    final colors = context.colors;
    final text = context.text;
    final quota = page.quota;
    final itemChipLabel = _itemFilter != null
        ? (_itemFilterName ?? l10n.movementsFilterItem)
        : l10n.movementsFilterItem;
    final stageChipLabel = _stageFilter != null
        ? switch (_stageFilter) {
            'before' => l10n.projectPhotoStageBefore,
            'during' => l10n.projectPhotoStageDuring,
            'after' => l10n.projectPhotoStageAfter,
            _ => l10n.projectPhotosFilterStage,
          }
        : l10n.projectPhotosFilterStage;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (widget.showInlineUpload && widget.canManage && widget.onUpload != null)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSize.spaceMD),
            child: AppButton.primary(
              text: l10n.projectDetailUploadPhotos,
              onPressed: _selectionMode ? null : widget.onUpload,
            ),
          ),
        if (quota.cap != null) _quotaBanner(l10n, colors, text, quota),
        ProjectPhotosFilterBar(
          itemLabel: itemChipLabel,
          stageLabel: stageChipLabel,
          itemApplied: _itemFilter != null,
          stageApplied: _stageFilter != null,
          onOpenItem: () => _openItemFilter(l10n),
          onOpenStage: () => _openStageFilter(l10n),
          onClearItem: () => setState(() {
            _itemFilter = null;
            _itemFilterName = null;
          }),
          onClearStage: () => setState(() => _stageFilter = null),
          showClearAll: _itemFilter != null || _stageFilter != null,
          onClearAll: () => setState(() {
            _itemFilter = null;
            _itemFilterName = null;
            _stageFilter = null;
          }),
        ),
        if (_selectionMode) ...[
          AppSize.spaceSM.gap,
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.projectPhotosSelectedCount(
                    DisplayDigits.formatInteger(_selected.length),
                  ),
                  style: text.bodyEmphasis,
                ),
              ),
              AppButton(
                text: l10n.delete,
                style: AppButtonStyle.text,
                onPressed: _selected.isEmpty ? null : () => _deleteSelected(l10n),
              ),
              IconButton(
                tooltip: l10n.projectPhotosShareSoon,
                onPressed: null,
                icon: const Icon(Icons.ios_share_outlined),
              ),
            ],
          ),
        ],
        AppSize.spaceMD.gap,
        if (page.photos.isEmpty)
          AppFallback.section(
            icon: Icons.photo_library_outlined,
            title: l10n.projectDetailPhotosEmptyTitle,
            description: l10n.projectDetailPhotosEmptyDescription,
          )
        else
          ..._groupedPhotoSections(context, l10n, page.photos),
      ],
    );
  }

  List<Widget> _groupedPhotoSections(
    BuildContext context,
    AppLocalizations l10n,
    List<ProjectPhotoRow> photos,
  ) {
    if (_itemFilter != null) {
      return [_photoGrid(context, l10n, photos)];
    }

    final groups = <String, List<ProjectPhotoRow>>{};
    final labels = <String, String>{};
    for (final photo in photos) {
      final key = photo.itemId ?? '';
      groups.putIfAbsent(key, () => []).add(photo);
      labels[key] = photo.itemName ?? l10n.navItems;
    }

    final keys = groups.keys.toList()
      ..sort((a, b) => (labels[a] ?? '').compareTo(labels[b] ?? ''));

    final widgets = <Widget>[];
    for (var gi = 0; gi < keys.length; gi++) {
      final key = keys[gi];
      if (gi > 0) widgets.add(AppSize.spaceLG.gap);
      widgets.add(
        Padding(
          padding: const EdgeInsets.only(bottom: AppSize.spaceSM),
          child: Text(
            labels[key] ?? l10n.navItems,
            style: context.text.bodyEmphasis,
          ),
        ),
      );
      widgets.add(_photoGrid(context, l10n, groups[key]!));
    }
    return widgets;
  }

  Widget _photoGrid(
    BuildContext context,
    AppLocalizations l10n,
    List<ProjectPhotoRow> photos,
  ) {
    final colors = context.colors;

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: AppSize.spaceSM,
        mainAxisSpacing: AppSize.spaceSM,
      ),
      itemCount: photos.length,
      itemBuilder: (context, index) {
        final photo = photos[index];
        final selected = _selected.contains(photo.id);
        final stageLabel = localizedProjectPhotoStage(l10n, photo.stage);
        return GestureDetector(
          onTap: () {
            if (_selectionMode) {
              setState(() {
                if (selected) {
                  _selected.remove(photo.id);
                } else {
                  _selected.add(photo.id);
                }
              });
              return;
            }
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => ProjectPhotoViewerScreen(
                  photos: photos,
                  initialIndex: index,
                  canManage: widget.canManage,
                  onDelete: widget.canManage
                      ? (id) => _deleteOne(l10n, id, photos)
                      : null,
                ),
              ),
            );
          },
          onLongPress: widget.canManage
              ? () {
                  setState(() {
                    _selectionMode = true;
                    _selected.add(photo.id);
                  });
                }
              : null,
          child: Stack(
            fit: StackFit.expand,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(AppSize.radiusSM),
                child: Image.network(
                  resolveMediaUploadUrl(photo.thumbUrl),
                  fit: BoxFit.cover,
                ),
              ),
              if (photo.isReceipt)
                PositionedDirectional(
                  top: AppSize.spaceXS,
                  start: AppSize.spaceXS,
                  child: _badge(l10n.projectPhotoReceiptBadge, colors),
                ),
              if (stageLabel != null)
                PositionedDirectional(
                  bottom: AppSize.spaceXS,
                  start: AppSize.spaceXS,
                  child: _stagePill(stageLabel, colors),
                ),
              if (selected)
                Container(
                  color: colors.primary.withValues(alpha: 0.35),
                  child: Icon(Icons.check_circle, color: colors.onPrimary),
                ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _deleteOne(
    AppLocalizations l10n,
    String id,
    List<ProjectPhotoRow> contextPhotos,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.projectPhotoDelete),
        content: Text(l10n.projectPhotosDeleteConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.delete),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    await ref.read(projectPhotosProvider(_query).notifier).deletePhotos([id]);
    if (!mounted) return;
    final navigator = Navigator.of(context);
    if (contextPhotos.length <= 1) {
      navigator.pop();
    } else {
      navigator.pop();
    }
  }

  Widget _badge(String label, AppColors colors) {
    return Material(
      color: colors.surface.withValues(alpha: 0.92),
      shape: AppShape.superellipse(radius: AppSize.radiusSM),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSize.spaceXS,
          vertical: 2,
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            color: colors.primaryDark,
          ),
        ),
      ),
    );
  }

  Widget _stagePill(String label, AppColors colors) {
    return Material(
      color: colors.onSurface.withValues(alpha: 0.72),
      shape: AppShape.superellipse(radius: AppSize.radiusSM),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSize.spaceXS,
          vertical: 2,
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: colors.surface,
          ),
        ),
      ),
    );
  }

  Widget _quotaBanner(
    AppLocalizations l10n,
    AppColors colors,
    AppText text,
    ProjectPhotoQuota quota,
  ) {
    final cap = quota.cap!;
    final warn = quota.used >= (cap - 5) && quota.used < cap;
    final full = !quota.canAdd;
    if (!warn && !full) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSize.spaceMD),
      child: Material(
        color: full ? colors.errorBg : colors.warningBg,
        shape: AppShape.superellipse(radius: AppSize.radiusSM),
        child: Padding(
          padding: const EdgeInsets.all(AppSize.spaceMD),
          child: Text(
            l10n.projectPhotosQuota(
              DisplayDigits.formatInteger(quota.used),
              DisplayDigits.formatInteger(cap),
            ),
            style: text.bodyEmphasis.copyWith(
              color: full ? colors.error : colors.warning,
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _openItemFilter(AppLocalizations l10n) async {
    final items = await fetchAllCatalogItems(
      ref.read(itemsRepositoryProvider),
    );
    if (!mounted) return;
    final picked = await showProjectPhotosItemSheet(
      context,
      items: items,
      currentItemId: _itemFilter,
    );
    if (!mounted || picked == null) return;
    setState(() {
      _itemFilter = picked.itemId;
      _itemFilterName = picked.itemName;
    });
  }

  Future<void> _openStageFilter(AppLocalizations l10n) async {
    final picked = await showProjectPhotosStageSheet(
      context,
      currentStage: _stageFilter,
    );
    if (!mounted || picked == null) return;
    setState(() => _stageFilter = picked.stage);
  }

  Future<void> _deleteSelected(AppLocalizations l10n) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.delete),
        content: Text(l10n.projectPhotosDeleteConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.delete),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    await ref.read(projectPhotosProvider(_query).notifier).deletePhotos(_selected);
    if (!mounted) return;
    setState(() {
      _selected.clear();
      _selectionMode = false;
    });
  }
}