import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bnood/l10n/app_localizations.dart';

import '../../../../core/account/account_context_providers.dart';
import '../../../../core/account/account_mutation_guards.dart';
import '../../../../core/app_state/client_mutation_refresh.dart';
import '../../../../core/network/api/api_error_user_message.dart';
import '../../../../core/network/api/auth_api_exception.dart';
import '../../../../core/shared/pagination/paging_refresh.dart';
import '../../../../core/ui/widgets/app_decision.dart';
import '../../../../core/ui/widgets/app_toaster.dart';
import '../../../../core/ui/widgets/toast/app_tone.dart';
import 'package:bnood/features/clients/data/clients_error_handler.dart';
import 'package:bnood/features/clients/data/clients_providers.dart';
import 'package:bnood/features/projects/data/projects_repository.dart';
import 'package:bnood/features/projects/presentation/providers/project_detail_provider.dart';
import 'package:bnood/features/subscription/presentation/actions/subscription_error_handler.dart';
import 'package:bnood/features/subscription/presentation/actions/subscription_gates.dart';

void refreshAfterProjectMutation(
  WidgetRef ref, {
  required String clientId,
  required String projectId,
}) {
  ref
      .read(
        projectDetailProvider((
          clientId: clientId,
          projectId: projectId,
        )).notifier,
      )
      .refreshSilently();
  refreshAfterClientMutation(ref, clientId: clientId);
  bumpPagingListRefresh(ref, PagingListIds.projects);
}

Future<bool> confirmArchiveProject({
  required BuildContext context,
  required WidgetRef ref,
  required String projectId,
  required String clientId,
  required String projectName,
}) async {
  if (!await guardOfficeWritable(context, ref)) return false;
  if (!context.mounted) return false;
  if (!await guardArchiveClient(context, ref)) return false;
  if (!context.mounted) return false;

  final l10n = AppLocalizations.of(context);
  final answer = await AppDecision.show(
    context,
    title: l10n.archiveProjectTitle,
    description: l10n.archiveProjectDescription(projectName),
    confirmLabel: l10n.archive,
    cancelLabel: l10n.cancel,
    tone: AppTone.danger,
    iconWidget: AppDecision.archiveDangerIcon(context),
  );
  if (answer != OverlayAnswer.confirmed || !context.mounted) return false;

  final isOffice = !ref.read(accountContextProvider).isPersonal;
  try {
    if (isOffice) {
      await ref.read(projectsRepositoryProvider).archiveProject(projectId);
    } else {
      await ref.read(clientsRepositoryProvider).archiveClient(clientId);
    }
    refreshAfterProjectMutation(
      ref,
      clientId: clientId,
      projectId: projectId,
    );
    if (context.mounted) {
      AppToaster.show(l10n.toastProjectArchived, kind: ToastKind.success);
      final navigator = Navigator.of(context);
      if (navigator.canPop()) {
        navigator.pop();
      }
    }
    return true;
  } on AuthApiException catch (e) {
    if (!context.mounted) return false;
    if (await handleClientsApiAuthError(context: context, ref: ref, error: e)) {
      return false;
    }
    if (!context.mounted) return false;
    if (await handleClientsApiSubscriptionError(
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

Future<bool> confirmDeleteProject({
  required BuildContext context,
  required WidgetRef ref,
  required String projectId,
  required String clientId,
  required String projectName,
}) async {
  if (!await guardOfficeWritable(context, ref)) return false;
  if (!context.mounted) return false;

  final l10n = AppLocalizations.of(context);
  final answer = await AppDecision.show(
    context,
    title: l10n.projectDeleteTitle,
    description: l10n.projectDeleteDescription(projectName),
    confirmLabel: l10n.delete,
    cancelLabel: l10n.cancel,
    tone: AppTone.danger,
    iconWidget: AppDecision.archiveDangerIcon(context),
  );
  if (answer != OverlayAnswer.confirmed || !context.mounted) return false;

  if (ref.read(accountContextProvider).isPersonal) {
    AppToaster.show(
      l10n.projectDeleteOfficeOnly,
      kind: ToastKind.failure,
    );
    return false;
  }

  try {
    await ref.read(projectsRepositoryProvider).deleteProject(projectId);
    refreshAfterProjectMutation(
      ref,
      clientId: clientId,
      projectId: projectId,
    );
    if (context.mounted) {
      AppToaster.show(l10n.toastProjectDeleted, kind: ToastKind.success);
      final navigator = Navigator.of(context);
      if (navigator.canPop()) {
        navigator.pop();
      }
    }
    return true;
  } on UnsupportedError {
    if (context.mounted) {
      AppToaster.show(
        l10n.projectDeleteOfficeOnly,
        kind: ToastKind.failure,
      );
    }
    return false;
  } on AuthApiException catch (e) {
    if (!context.mounted) return false;
    if (await handleClientsApiAuthError(context: context, ref: ref, error: e)) {
      return false;
    }
    if (!context.mounted) return false;
    if (await handleClientsApiSubscriptionError(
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