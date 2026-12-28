import '../../../l10n/app_localizations.dart';

/// Localized grid/viewer label for [stage] (`before` / `during` / `after`).
String? localizedProjectPhotoStage(AppLocalizations l10n, String? stage) {
  if (stage == null || stage.isEmpty) {
    return null;
  }
  return switch (stage) {
    'before' => l10n.projectPhotoStageBefore,
    'during' => l10n.projectPhotoStageDuring,
    'after' => l10n.projectPhotoStageAfter,
    _ => null,
  };
}