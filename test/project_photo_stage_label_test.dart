import 'package:bnood/features/projects/domain/project_photo_stage.dart';
import 'package:bnood/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('localizedProjectPhotoStage maps known stages', () {
    final ar = lookupAppLocalizations(const Locale('ar'));
    expect(localizedProjectPhotoStage(ar, 'before'), 'قبل');
    expect(localizedProjectPhotoStage(ar, 'during'), 'أثناء');
    expect(localizedProjectPhotoStage(ar, 'after'), 'بعد');
    expect(localizedProjectPhotoStage(ar, null), isNull);
    expect(localizedProjectPhotoStage(ar, ''), isNull);
  });

  test('localizedProjectPhotoStage maps EN', () {
    final en = lookupAppLocalizations(const Locale('en'));
    expect(localizedProjectPhotoStage(en, 'before'), 'Before');
    expect(localizedProjectPhotoStage(en, 'unknown'), isNull);
  });
}