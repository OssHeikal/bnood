import 'package:flutter/material.dart';

import '../../../../core/media/app_media_upload_url.dart';
import '../../../../core/services/config/theme/app_size.dart';
import '../../../../core/ui/widgets/custom_app_bar.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/project_photo_models.dart';

class ProjectPhotoViewerScreen extends StatefulWidget {
  const ProjectPhotoViewerScreen({
    super.key,
    required this.photos,
    required this.initialIndex,
    this.canManage = false,
    this.onDelete,
  });

  final List<ProjectPhotoRow> photos;
  final int initialIndex;
  final bool canManage;
  final Future<void> Function(String photoId)? onDelete;

  @override
  State<ProjectPhotoViewerScreen> createState() =>
      _ProjectPhotoViewerScreenState();
}

class _ProjectPhotoViewerScreenState extends State<ProjectPhotoViewerScreen> {
  late final PageController _controller;
  late int _index;

  @override
  void initState() {
    super.initState();
    _index = widget.initialIndex;
    _controller = PageController(initialPage: _index);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  String _stageLabel(AppLocalizations l10n, String? stage) => switch (stage) {
        'before' => l10n.projectPhotoStageBefore,
        'during' => l10n.projectPhotoStageDuring,
        'after' => l10n.projectPhotoStageAfter,
        _ => '',
      };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final photo = widget.photos[_index];
    final stageLabel = _stageLabel(l10n, photo.stage);

    return Scaffold(
      appBar: CustomAppBar(
        title: photo.itemName ?? l10n.projectDetailTabPhotos,
        subtitle: [
          if (photo.isReceipt) l10n.projectPhotoReceiptBadge,
          if (stageLabel.isNotEmpty) stageLabel,
        ].where((s) => s.isNotEmpty).join(' · '),
        actions: [
          if (widget.canManage && widget.onDelete != null)
            IconButton(
              tooltip: l10n.delete,
              icon: const Icon(Icons.delete_outline),
              onPressed: () => widget.onDelete!(photo.id),
            ),
        ],
      ),
      body: PageView.builder(
        controller: _controller,
        itemCount: widget.photos.length,
        onPageChanged: (i) => setState(() => _index = i),
        itemBuilder: (context, index) {
          final row = widget.photos[index];
          final url = resolveMediaUploadUrl(row.url);
          return InteractiveViewer(
            child: Center(
              child: Image.network(
                url,
                fit: BoxFit.contain,
                loadingBuilder: (context, child, progress) {
                  if (progress == null) return child;
                  return const Padding(
                    padding: EdgeInsets.all(AppSize.spaceXL),
                    child: CircularProgressIndicator(),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}