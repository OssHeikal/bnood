import 'package:flutter/material.dart';

import '../../../../core/ui/widgets/app_card.dart';
import '../../../../core/ui/widgets/app_fallback.dart';
import '../../../../l10n/app_localizations.dart';

/// Placeholder until slice 2 (photo library UI).
class ProjectDetailPhotosTab extends StatelessWidget {
  const ProjectDetailPhotosTab({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AppCard(
      child: AppFallback.section(
        icon: Icons.photo_library_outlined,
        title: l10n.projectDetailPhotosEmptyTitle,
        description: l10n.projectDetailPhotosEmptyDescription,
      ),
    );
  }
}