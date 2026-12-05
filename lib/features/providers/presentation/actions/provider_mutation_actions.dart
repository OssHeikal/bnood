import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bnood/l10n/app_localizations.dart';

import '../../../../core/network/api/api_error_user_message.dart';
import '../../../../core/network/api/auth_api_exception.dart';
import '../../../../core/domain/validation/egypt_mobile_phone_validation.dart';
import 'package:bnood/features/providers/data/app_provider_record.dart';
import 'package:bnood/features/providers/data/providers_error_handler.dart';
import 'package:bnood/features/providers/data/providers_riverpod.dart';
import '../../../../core/app_state/dashboard_mutation_refresh.dart';
import '../../../../core/shared/pagination/paging_refresh.dart';
import 'package:bnood/features/providers/presentation/providers/provider_detail_provider.dart';
import '../../../../core/ui/widgets/app_decision.dart';
import '../../../../core/ui/widgets/app_toaster.dart';
import '../../../../core/ui/widgets/toast/app_tone.dart';

void refreshAfterProviderMutation(WidgetRef ref, {String? providerId}) {
  refreshHomeDashboardSummaries(ref);
  bumpPagingListRefresh(ref, PagingListIds.providers);
  if (providerId != null) {
    ref.invalidate(providerDetailProvider(providerId));
  }
}

Future<AppProvider?> saveProviderCreate({
  required WidgetRef ref,
  required BuildContext context,
  required String name,
  required AppProviderType type,
  String? phone,
}) async {
  final repo = ref.read(appProvidersRepositoryProvider);
  try {
    final provider = await repo.createProvider(
      name: name,
      type: type,
      phone: egyptMobileForApi(phone),
    );
    refreshAfterProviderMutation(ref, providerId: provider.id);
    return provider;
  } on AuthApiException catch (e) {
    if (!context.mounted) return null;
    if (await handleProvidersApiAuthError(
      context: context,
      ref: ref,
      error: e,
    )) {
      return null;
    }
    if (e.isDuplicateName || e.isDuplicatePhone) rethrow;
    if (!context.mounted) return null;
    final l10n = AppLocalizations.of(context);
    AppToaster.show(apiErrorUserMessage(l10n, e), kind: ToastKind.failure);
    return null;
  }
}

Future<AppProvider?> saveProviderUpdate({
  required WidgetRef ref,
  required BuildContext context,
  required String providerId,
  required String name,
  required String phoneField,
}) async {
  final repo = ref.read(appProvidersRepositoryProvider);
  final normalized = egyptMobileForApi(phoneField);
  final clearPhone = normalized == null;
  try {
    final provider = await repo.updateProvider(
      id: providerId,
      name: name,
      phone: clearPhone ? null : normalized,
      clearPhone: clearPhone,
    );
    refreshAfterProviderMutation(ref, providerId: provider.id);
    return provider;
  } on AuthApiException catch (e) {
    if (!context.mounted) return null;
    if (await handleProvidersApiAuthError(
      context: context,
      ref: ref,
      error: e,
    )) {
      return null;
    }
    if (e.isDuplicateName || e.isDuplicatePhone) rethrow;
    if (!context.mounted) return null;
    final l10n = AppLocalizations.of(context);
    AppToaster.show(apiErrorUserMessage(l10n, e), kind: ToastKind.failure);
    return null;
  }
}

Future<bool> confirmDeleteProvider(
  BuildContext context,
  WidgetRef ref, {
  required String providerId,
  required String name,
}) async {
  final l10n = AppLocalizations.of(context);
  final answer = await AppDecision.show(
    context,
    title: l10n.deleteProviderTitle,
    description: l10n.deleteProviderDescription(name),
    confirmLabel: l10n.delete,
    cancelLabel: l10n.cancel,
    tone: AppTone.danger,
    iconWidget: AppDecision.archiveDangerIcon(context),
  );
  if (answer != OverlayAnswer.confirmed) return false;
  final repo = ref.read(appProvidersRepositoryProvider);
  try {
    await repo.deleteProvider(providerId);
    refreshAfterProviderMutation(ref, providerId: providerId);
    if (context.mounted) {
      AppToaster.show(l10n.toastProviderDeleted, kind: ToastKind.success);
    }
    return true;
  } on AuthApiException catch (e) {
    if (!context.mounted) return false;
    if (await handleProvidersApiAuthError(
      context: context,
      ref: ref,
      error: e,
    )) {
      return false;
    }
    AppToaster.show(apiErrorUserMessage(l10n, e), kind: ToastKind.failure);
    return false;
  }
}

String? duplicateProviderNameFieldError(
  AppLocalizations l10n,
  AuthApiException error,
) {
  if (error.isDuplicateName) return l10n.providerDuplicateNameError;
  return null;
}

String? duplicateProviderPhoneFieldError(
  AppLocalizations l10n,
  AuthApiException error,
) {
  if (error.isDuplicatePhone) return l10n.providerDuplicatePhoneError;
  return null;
}
