import 'package:flutter/material.dart';

import '../../services/config/extensions/num_extensions.dart';
import '../../services/config/theme/app_size.dart';
import 'buttons/app_button.dart';

/// Centered footer actions for phone detail tabs (items, craftsmen, suppliers, movements).
///
/// Assign/add uses filled [AppButton.primary]; see-all uses [AppButton.text].
class AppDetailTabFooter extends StatelessWidget {
  const AppDetailTabFooter({
    super.key,
    this.filledActionLabel,
    this.onFilledAction,
    this.filledEnabled = true,
    required this.seeAllLabel,
    required this.onSeeAll,
    this.seeAllEnabled = true,
    this.seeAllKey,
  });

  /// Primary filled CTA (craftsmen/suppliers assign only).
  final String? filledActionLabel;
  final VoidCallback? onFilledAction;
  final bool filledEnabled;

  final String seeAllLabel;
  final VoidCallback onSeeAll;
  final bool seeAllEnabled;
  final Key? seeAllKey;

  @override
  Widget build(BuildContext context) {
    final children = <Widget>[];

    if (filledActionLabel != null && onFilledAction != null) {
      children.add(
        AppButton.primary(
          text: filledActionLabel!,
          onPressed: filledEnabled ? onFilledAction : null,
        ),
      );
    }

    if (children.isNotEmpty) {
      children.add(AppSize.spaceMD.gap);
    }

    children.add(
      AppButton.text(
        key: seeAllKey ?? const Key('detail_tab_see_all'),
        text: seeAllLabel,
        onPressed: seeAllEnabled ? onSeeAll : null,
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: children,
    );
  }
}