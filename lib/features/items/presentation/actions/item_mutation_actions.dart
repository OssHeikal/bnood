import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bnood/l10n/app_localizations.dart';

import '../../../../core/network/api/api_error_user_message.dart';
import '../../../../core/network/api/auth_api_exception.dart';
import 'package:bnood/features/items/data/item_api_record.dart';
import 'package:bnood/features/items/data/items_error_handler.dart';
import 'package:bnood/features/items/data/items_providers.dart';
import '../../../../core/app_state/dashboard_mutation_refresh.dart';
import '../../../../core/shared/pagination/paging_refresh.dart';
import '../../../../core/ui/widgets/app_decision.dart';
import '../../../../core/ui/widgets/app_toaster.dart';
import '../../../../core/ui/widgets/toast/app_tone.dart';

void refreshAfterItemMutation(WidgetRef ref) {
  refreshHomeDashboardSummaries(ref);
  bumpPagingListRefresh(ref, PagingListIds.items);
  ref.invalidate(itemIconsCatalogProvider);
  ref.invalidate(itemsCatalogByIdProvider);
}

Future<CatalogItem?> saveItemCreate({
  required WidgetRef ref,
  required BuildContext context,
  required String name,
  required String iconKey,
  required String colorKey,
}) async {
  final repo = ref.read(itemsRepositoryProvider);
  try {
    final item = await repo.createItem(
      name: name,
      iconKey: iconKey,
      colorKey: colorKey,
    );
    refreshAfterItemMutation(ref);
    return item;
  } on AuthApiException catch (e) {
    if (!context.mounted) return null;
    if (await handleItemsApiAuthError(context: context, ref: ref, error: e)) {
      return null;
    }
    if (e.isDuplicateName) rethrow;
    if (!context.mounted) return null;
    final l10n = AppLocalizations.of(context);
    AppToaster.show(apiErrorUserMessage(l10n, e), kind: ToastKind.failure);
    return null;
  }
}

Future<CatalogItem?> saveItemUpdate({
  required WidgetRef ref,
  required BuildContext context,
  required String itemId,
  required String name,
  required String iconKey,
  required String colorKey,
}) async {
  final repo = ref.read(itemsRepositoryProvider);
  try {
    final item = await repo.updateItem(
      id: itemId,
      name: name,
      iconKey: iconKey,
      colorKey: colorKey,
    );
    refreshAfterItemMutation(ref);
    return item;
  } on AuthApiException catch (e) {
    if (!context.mounted) return null;
    if (await handleItemsApiAuthError(context: context, ref: ref, error: e)) {
      return null;
    }
    if (e.isDuplicateName) rethrow;
    if (!context.mounted) return null;
    final l10n = AppLocalizations.of(context);
    AppToaster.show(apiErrorUserMessage(l10n, e), kind: ToastKind.failure);
    return null;
  }
}

/// Confirms, then runs the unified delete. The server decides whether the item is
/// removed permanently (unused own item) or hidden for this user (linked or default).
Future<bool> confirmDeleteItem(
  BuildContext context,
  WidgetRef ref, {
  required String itemId,
  required String name,
}) async {
  final l10n = AppLocalizations.of(context);
  final answer = await AppDecision.show(
    context,
    title: l10n.deleteItemTitle,
    description: l10n.deleteItemDescription(name),
    confirmLabel: l10n.delete,
    cancelLabel: l10n.cancel,
    tone: AppTone.danger,
    iconWidget: AppDecision.archiveDangerIcon(context),
  );
  if (answer != OverlayAnswer.confirmed) return false;
  final repo = ref.read(itemsRepositoryProvider);
  try {
    await repo.deleteItem(itemId);
    refreshAfterItemMutation(ref);
    return true;
  } on AuthApiException catch (e) {
    if (!context.mounted) return false;
    if (await handleItemsApiAuthError(context: context, ref: ref, error: e)) {
      return false;
    }
    AppToaster.show(apiErrorUserMessage(l10n, e), kind: ToastKind.failure);
    return false;
  }
}

String? duplicateItemNameFieldError(
  AppLocalizations l10n,
  AuthApiException error,
) {
  if (error.isDuplicateName) return l10n.itemDuplicateNameError;
  return null;
}
