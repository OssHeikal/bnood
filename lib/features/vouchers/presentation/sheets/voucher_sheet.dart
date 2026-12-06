import 'dart:io';

import 'package:flutter/material.dart';
import 'package:bnood/l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../../../../core/domain/formatting/display_digits.dart';

import '../../../../core/services/config/extensions/num_extensions.dart';
import '../../../../core/services/config/extensions/text_style_extensions.dart';
import '../../../../core/services/config/theme/app_colors.dart';
import '../../../../core/services/config/theme/app_size.dart';
import '../../../../core/network/api/api_error_user_message.dart';
import '../../../../core/network/api/auth_api_exception.dart';
import 'package:bnood/features/clients/data/clients_providers.dart';
import '../../../../core/domain/money/money_format.dart';
import '../../../../core/domain/money/remote_money_format.dart';
import 'package:bnood/features/items/data/items_providers.dart';
import 'package:bnood/features/items/data/items_repository.dart';
import 'package:bnood/features/providers/data/providers_riverpod.dart';
import 'package:bnood/features/clients/data/client_list_archive_filter.dart';
import 'package:bnood/features/vouchers/data/vouchers_error_handler.dart';
import 'package:bnood/features/vouchers/data/app_voucher_record.dart';
import 'package:bnood/features/vouchers/data/vouchers_riverpod.dart';
import 'package:bnood/features/subscription/presentation/actions/subscription_error_handler.dart';
import 'package:bnood/features/subscription/presentation/actions/subscription_gates.dart';
import '../../../../core/ui/widgets/app_toaster.dart';
import '../../../../core/ui/widgets/buttons/app_button.dart';
import '../../../../core/ui/widgets/custom_list_tile.dart';
import '../../../../core/ui/widgets/custom_text_field.dart';
import 'package:bnood/features/providers/data/agreements_riverpod.dart';
import 'package:bnood/features/providers/data/app_provider_record.dart';
import '../../../../core/ui/widgets/entity_picker_load_page.dart';
import '../../../../core/ui/widgets/text_field/app_input_formatters.dart';
import 'package:bnood/features/vouchers/presentation/models/voucher_picker_agreements.dart';
import '../../../../core/ui/widgets/overlay_form_presentation.dart';
import '../../../../core/ui/widgets/sheet_drag_handle.dart';
import '../../../../core/ui/widgets/dashed_border_frame.dart';
import '../../../../core/ui/widgets/custom_app_bar.dart';
import '../../../../core/ui/widgets/app_decision.dart';
import '../../../../core/ui/widgets/app_pressable.dart';
import '../../../../core/ui/widgets/toast/app_tone.dart';
import 'package:bnood/features/vouchers/presentation/actions/inline_create_routes.dart';
import 'package:bnood/features/vouchers/presentation/widgets/receipt_image_codec.dart';
import 'package:bnood/features/vouchers/presentation/screens/voucher_item_create_page.dart';
import 'package:bnood/features/vouchers/presentation/models/voucher_provider_link.dart';
import 'package:bnood/features/vouchers/presentation/screens/voucher_screen.dart';
import 'package:bnood/features/vouchers/presentation/sheets/voucher_date_sheet.dart';
import 'package:bnood/features/vouchers/presentation/models/voucher_draft.dart';
import 'package:bnood/features/vouchers/presentation/models/voucher_amount_field_errors.dart';
import 'package:bnood/features/vouchers/presentation/models/voucher_return_max_amount.dart';
import 'package:bnood/features/vouchers/domain/app_voucher_type.dart';
import 'package:bnood/features/vouchers/presentation/actions/voucher_return_flow.dart';
import 'package:bnood/features/vouchers/presentation/widgets/voucher_form_chrome.dart';
import 'package:bnood/features/vouchers/presentation/actions/voucher_launcher.dart';
import 'package:bnood/features/vouchers/presentation/widgets/voucher_picker_cards.dart';
import 'package:bnood/features/vouchers/presentation/widgets/voucher_selector_field.dart';
import 'package:bnood/features/vouchers/presentation/actions/voucher_camera_pick_route.dart';
import 'package:bnood/features/vouchers/presentation/sheets/voucher_receipt_source_sheet.dart';
import 'package:bnood/features/vouchers/presentation/models/voucher_picker_resolution.dart';
import 'package:bnood/features/vouchers/presentation/widgets/voucher_receipt_picker.dart';
import 'package:bnood/features/vouchers/presentation/models/voucher_transaction_date_bounds.dart';
import 'package:bnood/features/vouchers/presentation/actions/voucher_remote_mutation.dart';
import 'package:bnood/features/vouchers/presentation/models/voucher_remote_receipts.dart';
import 'package:bnood/features/vouchers/presentation/models/voucher_receipt_upload_errors.dart';
import 'package:bnood/features/vouchers/presentation/widgets/voucher_sheet_receipt.dart';
import 'package:bnood/features/vouchers/presentation/widgets/voucher_linked_original_summary_card.dart';
import 'package:bnood/features/vouchers/presentation/widgets/voucher_edit_overflow_actions.dart';
import '../../../../core/ui/widgets/app_overflow_menu.dart';

enum VoucherSheetPresentation { modal, fullScreen }

final GlobalKey<VoucherSheetState> voucherSheetStateKey =
    GlobalKey<VoucherSheetState>();

class VoucherSheet extends ConsumerStatefulWidget {
  const VoucherSheet({
    super.key,
    this.presentation = VoucherSheetPresentation.modal,
  });

  final VoucherSheetPresentation presentation;

  @override
  ConsumerState<VoucherSheet> createState() => VoucherSheetState();
}

class VoucherSheetState extends ConsumerState<VoucherSheet> {
  final _formKey = GlobalKey<FormState>();
  final _amountCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  final _linkAmountCtrl = TextEditingController();
  late VoucherDraft _baselineDraft;
  var _baselineAmountText = '';
  var _baselineDescText = '';
  var _baselineReceiptPaths = <String>[];
  final _receiptRows = <VoucherSheetReceipt>[];
  final _pendingReceiptDeletes = <String>{};
  final _receiptPicker = VoucherReceiptPicker();
  var _recoveringLostPick = false;
  var _attemptedSubmit = false;
  var _saving = false;
  var _deleting = false;
  String? _amountApiError;
  String? _clientPickerError;
  String? _itemPickerError;
  String? _craftsmanPickerError;
  String? _returnProviderPickerError;

  bool get _isEditing =>
      ref.read(voucherDraftProvider).editingTransactionId != null;

  OverlayFormPresentation get _nestedPresentation =>
      widget.presentation == VoucherSheetPresentation.fullScreen
      ? OverlayFormPresentation.fullScreen
      : OverlayFormPresentation.inSheet;

  bool get hasNestedRouteToPop {
    final nav = Navigator.maybeOf(context);
    return nav != null && nav.canPop();
  }

  bool hasUnsavedChanges() {
    final draft = ref.read(voucherDraftProvider);
    if (!voucherDraftsEqual(draft, _baselineDraft)) return true;
    if (_amountCtrl.text.trim() != _baselineAmountText) return true;
    if (_descCtrl.text.trim() != _baselineDescText) return true;
    if (_linkAmountCtrl.text.trim().isNotEmpty) return true;
    final paths = _receiptRows.map((r) => r.localPath).toList();
    if (paths.length != _baselineReceiptPaths.length) return true;
    for (var i = 0; i < paths.length; i++) {
      if (paths[i] != _baselineReceiptPaths[i]) return true;
    }
    if (_pendingReceiptDeletes.isNotEmpty) return true;
    return false;
  }

  void _closeVoucherRoute() {
    if (widget.presentation == VoucherSheetPresentation.fullScreen) {
      if (context.mounted) Navigator.of(context).pop();
    } else {
      Navigator.of(context, rootNavigator: true).pop();
    }
  }

  Future<int?> _inlineAgreementAmountPiastres() async {
    final raw = _linkAmountCtrl.text.trim();
    if (raw.isEmpty) return null;
    return RemoteMoneyFormat.parseMajorInput(raw);
  }

  @override
  void initState() {
    super.initState();
    final draft = ref.read(voucherDraftProvider);
    _baselineDraft = draft;
    if (draft.amountPiastres != null) {
      final raw = RemoteMoneyFormat.majorInputTextFromMinor(
        draft.amountPiastres!,
      );
      _amountCtrl.text = ThousandsGroupingFormatter.formatDisplay(
        raw,
        allowDecimal: true,
      );
    }
    _descCtrl.text = draft.description ?? '';
    _baselineAmountText = _amountCtrl.text;
    _baselineDescText = _descCtrl.text;
    _receiptRows.addAll(
      ReceiptImageCodec.decode(
        draft.receiptImagePath,
      ).map((path) => VoucherSheetReceipt(localPath: path)),
    );
    _baselineReceiptPaths = _receiptRows.map((r) => r.localPath).toList();
    _amountCtrl.addListener(_onAmountTextChanged);
    if (draft.editingTransactionId != null) {
      _hydrateRemoteReceipts(draft.editingTransactionId!);
    }
    if (Platform.isAndroid) {
      _recoverAndroidLostPick();
    }
  }

  Future<void> _hydrateRemoteReceipts(String voucherId) async {
    try {
      final repo = ref.read(vouchersRepositoryProvider);
      final voucher = await repo.getVoucher(voucherId);
      if (!mounted) return;
      final rows = voucher.receipts.isEmpty
          ? <VoucherSheetReceipt>[]
          : await downloadRemoteReceipts(
              repo: repo,
              metadata: voucher.receipts,
            );
      if (!mounted) return;
      setState(() {
        _receiptRows
          ..clear()
          ..addAll(rows);
      });
    } catch (_) {
      // Keep sheet usable; receipts section may stay empty until retry.
    }
  }

  Future<void> _refreshRemoteReceiptsKeepingPendingUploads(
    String voucherId,
  ) async {
    final pendingUploads = _receiptRows
        .where((r) => r.isPendingUpload)
        .toList();
    await _hydrateRemoteReceipts(voucherId);
    if (!mounted) return;
    if (pendingUploads.isEmpty) return;
    setState(() => _receiptRows.addAll(pendingUploads));
  }

  Future<void> _recoverAndroidLostPick() async {
    if (_recoveringLostPick) {
      return;
    }
    _recoveringLostPick = true;
    try {
      final files = await _receiptPicker.recoverLostData();
      if (files.isEmpty || !mounted) {
        return;
      }
      final saved = <String>[];
      for (final file in files) {
        final path = await _persistPick(file);
        if (path != null) {
          saved.add(path);
        }
      }
      if (saved.isNotEmpty && mounted) {
        await _appendPaths(saved);
      }
    } on VoucherReceiptPickException {
      // Leave draft intact; user can re-attach.
    } finally {
      _recoveringLostPick = false;
    }
  }

  @override
  void dispose() {
    _amountCtrl.removeListener(_onAmountTextChanged);
    _amountCtrl.dispose();
    _descCtrl.dispose();
    _linkAmountCtrl.dispose();
    super.dispose();
  }

  void _onAmountTextChanged() {
    if (_amountApiError == null) return;
    setState(() => _amountApiError = null);
  }

  Future<void> _syncReturnMaxAmount() async {
    final draft = ref.read(voucherDraftProvider);
    if (!draft.isReturnKind) return;
    final max = await resolveReturnMaxAmountMinor(ref.read, draft);
    if (!mounted) return;
    ref.read(voucherDraftProvider.notifier).state = ref
        .read(voucherDraftProvider)
        .copyWith(maxReturnAmountMinor: max);
  }

  Future<void> _pickClient() async {
    if (_isEditing) return;
    await _pickClientRemote();
  }

  Future<void> _pickClientRemote() async {
    final clientsRepo = ref.read(clientsRepositoryProvider);
    final draft = ref.read(voucherDraftProvider);
    final l10n = AppLocalizations.of(context);
    final picked = await Navigator.of(context).push<String>(
      MaterialPageRoute(
        builder: (_) => EntityPickerLoadPage(
          title: l10n.navClients,
          presentation: _nestedPresentation,
          selectedId: draft.clientId,
          onBeforeCreate: (ctx) => guardCreateActiveProject(ctx, ref),
          onCreateRoute: () =>
              InlineCreateClientPage(presentation: _nestedPresentation),
          load: () async {
            final clientsPage = await clientsRepo.listClients(
              status: ClientListArchiveFilter.active,
            );
            final clients = clientsPage.items;
            final balances = <String, int>{
              for (final record in clients)
                record.client.id: record.balances?.remainingPiastres ?? 0,
            };
            return EntityPickerLoadedBundle(
              entries: clients
                  .map((c) => (c.client.id, c.client.name))
                  .toList(),
              emptyTitle: l10n.homeNoActiveClientsTitle,
              emptyDescription: l10n.homeNoActiveClientsDescription,
              tileBuilder: (ctx, id, selected, onSelect, showDivider) {
                final localeCode = Localizations.localeOf(ctx).languageCode;
                return VoucherPickerClientCard(
                  name: clients
                      .firstWhere((c) => c.client.id == id)
                      .client
                      .name,
                  clientId: id,
                  remainingPiastres: balances[id] ?? 0,
                  localeCode: localeCode,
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
    final record = await resolveRemoteClient(ref.read, picked);
    ref.read(voucherDraftProvider.notifier).state = ref
        .read(voucherDraftProvider)
        .copyWith(
          clientId: picked,
          clientLabel: record.client.name,
          projectId: record.project.id,
          clearCraftsman: true,
          clearSupplier: true,
          clearProviderLink: true,
          clearItem: true,
          clearOriginalLink: ref.read(voucherDraftProvider).isReturnKind,
        );
    setState(() {
      _clientPickerError = null;
      _linkAmountCtrl.clear();
    });
    await _syncReturnMaxAmount();
  }

  Future<void> _pickItem() async {
    final draft = ref.read(voucherDraftProvider);
    final l10n = AppLocalizations.of(context);
    final picked = await Navigator.of(context).push<String>(
      MaterialPageRoute(
        builder: (_) => EntityPickerLoadPage(
          title: l10n.item,
          presentation: _nestedPresentation,
          selectedId: draft.itemId,
          onCreateRoute: () => const VoucherItemCreatePage(),
          load: () async {
            final List<
              ({String id, String name, String colorKey, String iconKey})
            >
            items;
            final catalogItems = await fetchAllCatalogItems(
              ref.read(itemsRepositoryProvider),
              status: ItemCatalogListStatus.active,
            );
            items = catalogItems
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
    ref.read(voucherDraftProvider.notifier).state = ref
        .read(voucherDraftProvider)
        .copyWith(itemId: picked, itemLabel: label);
    setState(() => _itemPickerError = null);
  }

  Future<void> _pickSupplier() async {
    await _pickSupplierRemote();
  }

  Future<void> _pickSupplierRemote() async {
    final draft = ref.read(voucherDraftProvider);
    final clientId = draft.clientId;
    final l10n = AppLocalizations.of(context);
    var linkedForPick = const <String>{};
    final remainingForPick = <String, int>{};
    final picked = await Navigator.of(context).push<String>(
      MaterialPageRoute(
        builder: (_) => EntityPickerLoadPage(
          title: l10n.supplier,
          presentation: _nestedPresentation,
          selectedId: draft.supplierId,
          onCreateRoute: () =>
              InlineCreateSupplierPage(presentation: _nestedPresentation),
          load: () async {
            final suppliers = await ref
                .read(appProvidersRepositoryProvider)
                .listAllSuppliers();
            if (clientId != null) {
              final agreements = await ref
                  .read(appAgreementsRepositoryProvider)
                  .listAllClientAgreements(clientId);
              final ctx = remoteAgreementContext(
                agreements,
                AppProviderType.supplier,
              );
              linkedForPick = ctx.linkedIds;
              remainingForPick
                ..clear()
                ..addAll(ctx.remainingByProviderId);
            } else {
              linkedForPick = const {};
              remainingForPick.clear();
            }
            return EntityPickerLoadedBundle(
              entries: suppliers.map((s) => (s.id, s.name)).toList(),
              searchKeys: suppliers.map((s) => s.phone ?? '').toList(),
              tileBuilder: (ctx, id, selected, onSelect, showDivider) {
                final s = suppliers.firstWhere((e) => e.id == id);
                final localeCode = Localizations.localeOf(ctx).languageCode;
                return VoucherPickerSupplierCard(
                  providerId: id,
                  name: s.name,
                  phone: s.phone,
                  localeCode: localeCode,
                  linkedToClient: linkedForPick.contains(s.id),
                  remainingPiastres: remainingForPick[id],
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
    final suppliers = await ref
        .read(appProvidersRepositoryProvider)
        .listAllSuppliers();
    final label = await resolveRemoteProviderLabel(
      ref.read,
      picked,
      cached: suppliers,
    );
    ref.read(voucherDraftProvider.notifier).state = ref
        .read(voucherDraftProvider)
        .copyWith(
          supplierId: picked,
          supplierLabel: label,
          providerLinkedToClient: linkedForPick.contains(picked),
        );
    setState(() => _linkAmountCtrl.clear());
  }

  Future<void> _pickCraftsman() async {
    await _pickCraftsmanRemote();
  }

  Future<void> _pickCraftsmanRemote() async {
    final draft = ref.read(voucherDraftProvider);
    final clientId = draft.clientId;
    final l10n = AppLocalizations.of(context);
    var linkedForPick = const <String>{};
    final remainingForPick = <String, int>{};
    final picked = await Navigator.of(context).push<String>(
      MaterialPageRoute(
        builder: (_) => EntityPickerLoadPage(
          title: l10n.craftsman,
          presentation: _nestedPresentation,
          selectedId: draft.craftsmanId,
          onCreateRoute: () =>
              InlineCreateCraftsmanPage(presentation: _nestedPresentation),
          load: () async {
            final craftsmen = await ref
                .read(appProvidersRepositoryProvider)
                .listAllCraftsmen();
            if (clientId != null) {
              final agreements = await ref
                  .read(appAgreementsRepositoryProvider)
                  .listAllClientAgreements(clientId);
              final agreementCtx = remoteAgreementContext(
                agreements,
                AppProviderType.craftsman,
              );
              linkedForPick = agreementCtx.linkedIds;
              remainingForPick
                ..clear()
                ..addAll(agreementCtx.remainingByProviderId);
            } else {
              linkedForPick = const {};
              remainingForPick.clear();
            }
            return EntityPickerLoadedBundle(
              entries: craftsmen.map((c) => (c.id, c.name)).toList(),
              searchKeys: craftsmen.map((c) => '').toList(),
              emptyTitle: l10n.providersEmptyCraftsmenTitle,
              emptyDescription: l10n.providersEmptyDescription,
              tileBuilder: (ctx, id, selected, onSelect, showDivider) {
                final c = craftsmen.firstWhere((e) => e.id == id);
                final localeCode = Localizations.localeOf(ctx).languageCode;
                return VoucherPickerCraftsmanCard(
                  providerId: id,
                  name: c.name,
                  trade: null,
                  localeCode: localeCode,
                  linkedToClient: linkedForPick.contains(c.id),
                  remainingPiastres: remainingForPick[id],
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
    final craftsmen = await ref
        .read(appProvidersRepositoryProvider)
        .listAllCraftsmen();
    final label = await resolveRemoteProviderLabel(
      ref.read,
      picked,
      cached: craftsmen,
    );
    ref.read(voucherDraftProvider.notifier).state = ref
        .read(voucherDraftProvider)
        .copyWith(
          craftsmanId: picked,
          craftsmanLabel: label,
          providerLinkedToClient: linkedForPick.contains(picked),
        );
    setState(() {
      _craftsmanPickerError = null;
      _linkAmountCtrl.clear();
    });
  }

  void _applyDraftToForm(VoucherDraft draft, {bool resetReceipts = false}) {
    _amountCtrl.clear();
    _descCtrl.clear();
    _linkAmountCtrl.clear();
    _baselineAmountText = '';
    _baselineDescText = '';
    _baselineDraft = draft;
    _attemptedSubmit = false;
    if (resetReceipts) {
      _receiptRows.clear();
      _pendingReceiptDeletes.clear();
      _baselineReceiptPaths = [];
    }
    setState(() {});
  }

  Future<void> _beginLinkedReturn(String returnKind) async {
    final draft = ref.read(voucherDraftProvider);
    final id = draft.editingTransactionId;
    final projectId = draft.projectId;
    if (id == null || projectId == null) return;
    setState(() => _saving = true);
    try {
      final repo = ref.read(vouchersRepositoryProvider);
      final original = await repo.getVoucher(id);
      if (!mounted) return;
      final localeCode = Localizations.localeOf(context).languageCode;
      final next = await linkedReturnDraftFromOriginal(
        original: original,
        returnKind: returnKind,
        projectId: projectId,
        read: ref.read,
      );
      final label = voucherOriginalLinkLabel(original, localeCode: localeCode);
      ref.read(voucherDraftProvider.notifier).state = next.copyWith(
        originalVoucherLabel: label,
      );
      _applyDraftToForm(
        ref.read(voucherDraftProvider),
        resetReceipts: true,
      );
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _pickOriginalVoucher() async {
    final l10n = AppLocalizations.of(context);
    final draft = ref.read(voucherDraftProvider);
    if (draft.clientId == null) {
      setState(() => _clientPickerError = l10n.voucherSelectClient);
      return;
    }
    if (!draft.isReturnKind) return;
    final localeCode = Localizations.localeOf(context).languageCode;
    final linkType = AppVoucherTypes.originalTypeForLinkedReturn(draft.kind);
    final repo = ref.read(vouchersRepositoryProvider);
    final page = await repo.listClientVouchers(
      clientId: draft.clientId!,
      type: linkType,
      perPage: 50,
    );
    if (!mounted) return;
    if (page.items.isEmpty) {
      AppToaster.show(l10n.voucherNoOriginalVouchers, kind: ToastKind.failure);
      return;
    }
    final picked = await showModalBottomSheet<AppVoucher>(
      context: context,
      useRootNavigator: true,
      builder: (ctx) {
        return SafeArea(
          child: ListView(
            shrinkWrap: true,
            children: [
              Padding(
                padding: const EdgeInsets.all(AppSize.spaceMD),
                child: Text(
                  l10n.voucherSelectOriginalVoucher,
                  style: ctx.text.title,
                ),
              ),
              for (final voucher in page.items)
                ListTile(
                  title: Text(voucherOriginalLinkLabel(
                    voucher,
                    localeCode: localeCode,
                  )),
                  subtitle: Text(
                    voucher.description?.trim().isNotEmpty == true
                        ? voucher.description!.trim()
                        : voucher.itemName ?? '',
                  ),
                  onTap: () => Navigator.pop(ctx, voucher),
                ),
            ],
          ),
        );
      },
    );
    if (picked == null || !mounted) return;
    await _applyLinkedOriginalVoucher(picked);
  }

  Future<void> _applyLinkedOriginalVoucher(AppVoucher picked) async {
    final draft = ref.read(voucherDraftProvider);
    final clientId = draft.clientId;
    if (clientId == null) return;
    final localeCode = Localizations.localeOf(context).languageCode;
    if (!mounted) return;
    final originalDay = picked.voucherDate.toLocal();
    var nextDate = draft.date ?? DateTime.now();
    final nextLocal = DateTime(nextDate.year, nextDate.month, nextDate.day);
    final originalLocal = DateTime(
      originalDay.year,
      originalDay.month,
      originalDay.day,
    );
    if (nextLocal.isBefore(originalLocal)) {
      nextDate = originalDay;
    }
    var next = draft.copyWith(
      originalVoucherId: picked.id,
      originalVoucherLabel: voucherOriginalLinkLabel(
        picked,
        localeCode: localeCode,
      ),
      originalVoucherDate: picked.voucherDate,
      originalVoucherAmountMinor: picked.amountMinor,
      itemId: picked.itemId,
      itemLabel: picked.itemName,
      expenseType: picked.expenseClassification ?? draft.expenseType,
      supplierId: picked.supplierId,
      supplierLabel: picked.expenseClassification == 'materials'
          ? picked.providerName
          : null,
      craftsmanId: picked.craftsmanId,
      craftsmanLabel: picked.expenseClassification == 'labor'
          ? picked.providerName
          : null,
      date: nextDate,
    );
    final maxMinor = await resolveReturnMaxAmountMinor(ref.read, next);
    if (!mounted) return;
    ref.read(voucherDraftProvider.notifier).state = next.copyWith(
      maxReturnAmountMinor: maxMinor,
    );
    setState(() {
      _itemPickerError = null;
      _returnProviderPickerError = null;
      _craftsmanPickerError = null;
    });
  }

  Future<void> _clearLinkedOriginal() async {
    ref.read(voucherDraftProvider.notifier).state = ref
        .read(voucherDraftProvider)
        .copyWith(
          clearOriginalLink: true,
          clearItem: true,
          clearSupplier: true,
          clearCraftsman: true,
        );
    setState(() {
      _itemPickerError = null;
      _returnProviderPickerError = null;
      _craftsmanPickerError = null;
    });
    await _syncReturnMaxAmount();
  }

  Future<void> _pickReturnProvider() async {
    final draft = ref.read(voucherDraftProvider);
    final clientId = draft.clientId;
    final l10n = AppLocalizations.of(context);
    var linkedForPick = const <String>{};
    final remainingForPick = <String, int>{};
    final picked = await Navigator.of(context).push<String>(
      MaterialPageRoute(
        builder: (_) => EntityPickerLoadPage(
          title: l10n.voucherReturnProviderLabel,
          presentation: _nestedPresentation,
          selectedId: draft.returnProviderId,
          onCreateRoute: () =>
              InlineCreateSupplierPage(presentation: _nestedPresentation),
          load: () async {
            final repo = ref.read(appProvidersRepositoryProvider);
            final suppliers = await repo.listAllSuppliers();
            final craftsmen = await repo.listAllCraftsmen();
            final combined = [...suppliers, ...craftsmen]
              ..sort((a, b) => a.name.compareTo(b.name));
            if (clientId != null) {
              final agreements = await ref
                  .read(appAgreementsRepositoryProvider)
                  .listAllClientAgreements(clientId);
              linkedForPick = {
                ...remoteAgreementContext(
                  agreements,
                  AppProviderType.supplier,
                ).linkedIds,
                ...remoteAgreementContext(
                  agreements,
                  AppProviderType.craftsman,
                ).linkedIds,
              };
              for (final ctx in [
                remoteAgreementContext(agreements, AppProviderType.supplier),
                remoteAgreementContext(agreements, AppProviderType.craftsman),
              ]) {
                remainingForPick.addAll(ctx.remainingByProviderId);
              }
            }
            return EntityPickerLoadedBundle(
              entries: combined.map((p) => (p.id, p.name)).toList(),
              searchKeys: combined.map((p) => p.phone ?? '').toList(),
              tileBuilder: (ctx, id, selected, onSelect, showDivider) {
                final provider = combined.firstWhere((e) => e.id == id);
                final localeCode = Localizations.localeOf(ctx).languageCode;
                if (provider.type == AppProviderType.craftsman) {
                  return VoucherPickerCraftsmanCard(
                    providerId: id,
                    name: provider.name,
                    trade: null,
                    localeCode: localeCode,
                    linkedToClient: linkedForPick.contains(id),
                    remainingPiastres: remainingForPick[id],
                    selected: selected,
                    onTap: onSelect,
                    showDivider: showDivider,
                  );
                }
                return VoucherPickerSupplierCard(
                  providerId: id,
                  name: provider.name,
                  phone: provider.phone,
                  localeCode: localeCode,
                  linkedToClient: linkedForPick.contains(id),
                  remainingPiastres: remainingForPick[id],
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
    final repo = ref.read(appProvidersRepositoryProvider);
    final suppliers = await repo.listAllSuppliers();
    final craftsmen = await repo.listAllCraftsmen();
    final provider = [...suppliers, ...craftsmen].firstWhere(
      (p) => p.id == picked,
    );
    final label = provider.name;
    if (provider.type == AppProviderType.craftsman) {
      ref.read(voucherDraftProvider.notifier).state = ref
          .read(voucherDraftProvider)
          .copyWith(
            craftsmanId: picked,
            craftsmanLabel: label,
            expenseType: 'labor',
            clearSupplier: true,
            providerLinkedToClient: linkedForPick.contains(picked),
          );
    } else {
      ref.read(voucherDraftProvider.notifier).state = ref
          .read(voucherDraftProvider)
          .copyWith(
            supplierId: picked,
            supplierLabel: label,
            expenseType: 'materials',
            clearCraftsman: true,
            providerLinkedToClient: linkedForPick.contains(picked),
          );
    }
    setState(() => _returnProviderPickerError = null);
  }

  String? _providerTypeLabel(VoucherDraft draft, AppLocalizations l10n) {
    if (draft.craftsmanId != null) return l10n.craftsman;
    if (draft.supplierId != null) return l10n.supplier;
    if (draft.expenseType == 'labor') return l10n.craftsman;
    if (draft.expenseType == 'materials') return l10n.supplier;
    return null;
  }

  bool _validatePickers(VoucherDraft draft, AppLocalizations l10n) {
    var valid = true;
    if (draft.projectId == null || draft.clientId == null) {
      _clientPickerError = l10n.voucherSelectClient;
      valid = false;
    }
    if (draft.kind == AppVoucherTypes.spend) {
      if (draft.itemId == null) {
        _itemPickerError = l10n.voucherSelectItem;
        valid = false;
      }
      if (draft.expenseType == 'labor' && draft.craftsmanId == null) {
        _craftsmanPickerError = l10n.voucherSelectCraftsman;
        valid = false;
      }
    }
    if (draft.isSpendReturnManual) {
      if (draft.itemId == null) {
        _itemPickerError = l10n.voucherSelectItem;
        valid = false;
      }
      if (draft.returnProviderId == null) {
        _returnProviderPickerError = l10n.voucherSelectReturnProvider;
        valid = false;
      }
    }
    return valid;
  }

  /// App bar overflow (edit mode).
  void requestDelete() => _confirmDelete();

  void requestLinkedReturn(String returnKind) =>
      _beginLinkedReturn(returnKind);

  Future<void> _confirmDelete() async {
    if (_saving || _deleting) return;
    final draft = ref.read(voucherDraftProvider);
    final txId = draft.editingTransactionId;
    if (txId == null) return;
    final l10n = AppLocalizations.of(context);
    final answer = await AppDecision.show(
      context,
      title: l10n.deleteMovementTitle,
      description: l10n.deleteMovementBody,
      confirmLabel: l10n.delete,
      cancelLabel: l10n.cancel,
      tone: AppTone.danger,
      iconWidget: AppDecision.archiveDangerIcon(context),
    );
    if (answer != OverlayAnswer.confirmed || !mounted) return;

    setState(() => _deleting = true);
    try {
      final ok = await deleteRemoteVoucher(
        context: context,
        ref: ref,
        draft: draft,
      );
      if (!ok) return;
      AppToaster.show(l10n.toastVoucherDeleted, kind: ToastKind.success);
      if (mounted) _closeVoucherRoute();
    } on AuthApiException catch (e) {
      if (!mounted) return;
      if (await handleVouchersApiAuthError(
        context: context,
        ref: ref,
        error: e,
      )) {
        return;
      }
      if (!mounted) return;
      if (await handleSubscriptionApiError(
        context: context,
        ref: ref,
        error: e,
      )) {
        return;
      }
      AppToaster.show(apiErrorUserMessage(l10n, e), kind: ToastKind.failure);
    } catch (e) {
      if (mounted) {
        AppToaster.show(apiErrorUserMessage(l10n, e), kind: ToastKind.failure);
      }
    } finally {
      if (mounted) setState(() => _deleting = false);
    }
  }

  Future<void> _save() async {
    if (_saving || _deleting) return;
    final l10n = AppLocalizations.of(context);
    setState(() => _attemptedSubmit = true);
    final draft = ref.read(voucherDraftProvider);
    final amountFieldValid = _formKey.currentState?.validate() == true;
    final pickersValid = _validatePickers(draft, l10n);
    if (!amountFieldValid || !pickersValid) {
      setState(() {});
      return;
    }
    if (!await guardFinancialMutation(context, ref)) return;
    final amount = RemoteMoneyFormat.parseMajorInput(_amountCtrl.text);
    if (amount == null || amount <= 0) return;

    if (draft.originalVoucherDate != null && draft.date != null) {
      final orig = DateTime(
        draft.originalVoucherDate!.year,
        draft.originalVoucherDate!.month,
        draft.originalVoucherDate!.day,
      );
      final tx = DateTime(
        draft.date!.year,
        draft.date!.month,
        draft.date!.day,
      );
      if (tx.isBefore(orig)) {
        AppToaster.show(
          l10n.voucherReturnDateBeforeOriginal,
          kind: ToastKind.failure,
        );
        return;
      }
    }

    setState(() => _saving = true);
    final needsProviderLink =
        draft.kind == AppVoucherTypes.spend &&
        draft.providerLinkedToClient != true;
    final linkAmount = needsProviderLink
        ? await _inlineAgreementAmountPiastres()
        : null;
    try {
      if (needsProviderLink) {
        await ensureVoucherProviderAgreementBeforeSave(
          ref: ref,
          draft: draft,
          agreementAmountPiastres: linkAmount,
        );
      }
      if (!mounted) return;
      final result = await saveRemoteVoucher(
        context: context,
        ref: ref,
        draft: draft,
        amountMinor: amount,
        description: _descCtrl.text,
        receipts: _receiptRows,
        pendingReceiptDeletes: _pendingReceiptDeletes.toList(),
      );
      if (!result.voucherSaved) {
        if (mounted) setState(() => _saving = false);
        return;
      }
      if (result.voucher != null) {
        ref.read(voucherDraftProvider.notifier).state = draft.copyWith(
          editingTransactionId: result.voucher!.id,
        );
      }
      if (mounted) {
        _pendingReceiptDeletes.removeWhere(
          (id) => result.deletedReceiptIds.contains(id),
        );
        _pendingReceiptDeletes.addAll(result.failedDeleteReceiptIds);
        setState(
          () => _receiptRows
            ..clear()
            ..addAll(result.receipts),
        );
      }
      if (result.failedReceiptDeletes > 0) {
        if (mounted && result.voucher != null) {
          await _refreshRemoteReceiptsKeepingPendingUploads(result.voucher!.id);
          AppToaster.show(
            l10n.voucherReceiptDeleteRetry,
            kind: ToastKind.warning,
          );
          setState(() => _saving = false);
        }
        return;
      }
      if (result.failedReceiptUploads > 0) {
        if (mounted) {
          AppToaster.show(
            voucherReceiptUploadErrorMessage(l10n, result.lastReceiptError),
            kind: ToastKind.warning,
          );
          setState(() => _saving = false);
        }
        return;
      }
      final successMessage = draft.editingTransactionId != null
          ? l10n.toastVoucherUpdated
          : l10n.toastVoucherCreated;
      AppToaster.show(successMessage, kind: ToastKind.success);
      if (mounted) _closeVoucherRoute();
      return;
    } on AuthApiException catch (e) {
      if (!mounted) return;
      if (await handleVouchersApiAuthError(
        context: context,
        ref: ref,
        error: e,
      )) {
        return;
      }
      if (!mounted) return;
      if (await handleSubscriptionApiError(
        context: context,
        ref: ref,
        error: e,
      )) {
        return;
      }
      final amountError = voucherSaveAmountFieldError(l10n, e);
      if (amountError != null) {
        setState(() {
          _amountApiError = amountError;
          _attemptedSubmit = true;
        });
        _formKey.currentState?.validate();
        return;
      }
      AppToaster.show(apiErrorUserMessage(l10n, e), kind: ToastKind.failure);
    } catch (e) {
      if (mounted) {
        AppToaster.show(apiErrorUserMessage(l10n, e), kind: ToastKind.failure);
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _pickDate() async {
    final draft = ref.read(voucherDraftProvider);
    final initial = draft.date ?? DateTime.now();
    var firstDate = VoucherTransactionDateBounds.first;
    if (draft.originalVoucherDate != null) {
      final orig = draft.originalVoucherDate!.toLocal();
      final floor = DateTime(orig.year, orig.month, orig.day);
      if (floor.isAfter(firstDate)) {
        firstDate = floor;
      }
    }
    final picked = await showVoucherDateSheet(
      context,
      initial: initial,
      firstDate: firstDate,
      lastDate: VoucherTransactionDateBounds.last,
      presentation: _nestedPresentation,
      fullscreenDialog: false,
    );
    if (picked == null || !mounted) return;
    ref.read(voucherDraftProvider.notifier).state = draft.copyWith(
      date: picked,
    );
    setState(() {});
  }

  String _formattedDate(DateTime date) {
    final locale = Localizations.localeOf(context).languageCode;
    final raw = DateFormat.yMMMd(locale).format(date);
    return DisplayDigits.toWesternDigits(raw);
  }

  Future<String?> _persistPick(XFile file) async {
    final docs = await getApplicationDocumentsDirectory();
    final dir = Directory(p.join(docs.path, 'receipts'));
    if (!await dir.exists()) await dir.create(recursive: true);
    final name =
        '${DateTime.now().microsecondsSinceEpoch}${p.extension(file.path)}';
    final saved = await File(file.path).copy(p.join(dir.path, name));
    return saved.path;
  }

  Future<void> _appendPaths(List<String> paths) async {
    if (paths.isEmpty) return;
    const remote = true;
    setState(() {
      _receiptRows.addAll(
        paths.map(
          (path) => VoucherSheetReceipt(localPath: path, needsUpload: remote),
        ),
      );
    });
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
      if (result == null || !mounted) {
        return;
      }
      if (result.error != null) {
        AppToaster.show(
          voucherReceiptPickUserMessage(l10n, result.error!),
          kind: ToastKind.warning,
        );
        return;
      }
      final file = result.file;
      if (file == null) {
        return;
      }
      final saved = await _persistPick(file);
      if (saved != null) {
        await _appendPaths([saved]);
      }
    } catch (_) {
      if (!mounted) {
        return;
      }
      AppToaster.show(l10n.voucherReceiptAttachFailed, kind: ToastKind.warning);
    }
  }

  Future<void> _openAttachChooser() async {
    final choice = await showVoucherReceiptSourceSheet(context);
    if (!mounted || choice == null) return;
    switch (choice) {
      case VoucherReceiptSource.camera:
        await _attachFromCamera();
      case VoucherReceiptSource.gallery:
        await _attachFromGallery();
    }
  }

  Future<void> _attachFromGallery() async {
    final l10n = AppLocalizations.of(context);
    try {
      final files = await _receiptPicker.pickGallery();
      if (files.isEmpty) {
        return;
      }
      final saved = <String>[];
      for (final file in files) {
        final path = await _persistPick(file);
        if (path != null) {
          saved.add(path);
        }
      }
      await _appendPaths(saved);
    } on VoucherReceiptPickException catch (e) {
      if (!mounted) {
        return;
      }
      AppToaster.show(
        voucherReceiptPickUserMessage(l10n, e),
        kind: ToastKind.warning,
      );
    } catch (_) {
      if (!mounted) {
        return;
      }
      AppToaster.show(l10n.voucherReceiptAttachFailed, kind: ToastKind.warning);
    }
  }

  Future<void> _removeReceiptAt(int index) async {
    final row = _receiptRows[index];
    const remote = true;
    if (remote && _isEditing && row.serverId != null) {
      setState(() {
        _pendingReceiptDeletes.add(row.serverId!);
        _receiptRows.removeAt(index);
      });
      return;
    }
    if (!mounted) return;
    setState(() => _receiptRows.removeAt(index));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    ref.listen(voucherDraftProvider, (previous, next) {
      if (next.clientId != null &&
          next.projectId != null &&
          _clientPickerError != null) {
        setState(() => _clientPickerError = null);
      }
    });
    final draft = ref.watch(voucherDraftProvider);
    final isEditing = draft.editingTransactionId != null;
    final showRegularSpendFields = draft.kind == AppVoucherTypes.spend;
    final showReturnFlow = draft.isReturnKind;
    final showSpendReturnManual = draft.isSpendReturnManual;
    final canChangeLinkedOriginal = showReturnFlow && !isEditing;
    final localeCode = Localizations.localeOf(context).languageCode;
    final kindTab = voucherKindTabForKind(draft.kind);
    final returnFlavor = draft.isReturnKind
        ? draft.kind
        : AppVoucherTypes.spendReturn;
    final title = isEditing
        ? l10n.edit
        : switch (draft.kind) {
            AppVoucherTypes.spendReturn => l10n.voucherSpendReturnTitle,
            AppVoucherTypes.clientRefund => l10n.voucherClientRefundTitle,
            AppVoucherTypes.spend => l10n.voucherSpendTitle,
            _ => l10n.voucherReceiveTitle,
          };
    final saveLabel = isEditing
        ? l10n.save
        : switch (draft.kind) {
            AppVoucherTypes.spendReturn => l10n.voucherSaveSpendReturn,
            AppVoucherTypes.clientRefund => l10n.voucherSaveClientRefund,
            AppVoucherTypes.spend => l10n.voucherSaveSpend,
            _ => l10n.voucherSaveReceive,
          };
    final txDate = draft.date ?? DateTime.now();
    final contextLine = draft.clientLabel != null
        ? l10n.voucherContextClient(draft.clientLabel!)
        : l10n.voucherContextGeneric;

    Widget saveButton = draft.kind == AppVoucherTypes.spend && !isEditing
        ? AppButton.destructive(
            text: saveLabel,
            isLoading: _saving,
            onPressed: (_saving || _deleting) ? null : _save,
          )
        : AppButton.primary(
            text: saveLabel,
            isLoading: _saving,
            onPressed: (_saving || _deleting) ? null : _save,
          );

    final footerActions = saveButton;

    final editOverflowActions = buildVoucherEditOverflowActions(
      l10n: l10n,
      draft: draft,
      onDelete: () {
        if (_saving || _deleting) return;
        requestDelete();
      },
      onLinkedReturn: (returnKind) {
        if (_saving || _deleting) return;
        requestLinkedReturn(returnKind);
      },
    );

    final footerBottom =
        AppSize.spaceMD + MediaQuery.viewPaddingOf(context).bottom;
    final fullScreen =
        widget.presentation == VoucherSheetPresentation.fullScreen;
    final showLinkAmount =
        draft.kind == AppVoucherTypes.spend &&
        draft.providerLinkedToClient != true &&
        ((draft.expenseType == 'labor' && draft.craftsmanId != null) ||
            (draft.expenseType == 'materials' && draft.supplierId != null));
    final maxReturnHint = draft.maxReturnAmountMinor == null
        ? null
        : l10n.voucherReturnMaxAmountHint(
            RemoteMoneyFormat.formatMinor(draft.maxReturnAmountMinor!),
          );

    final body = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (!fullScreen)
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSize.screenPadding,
              AppSize.spaceSM,
              AppSize.screenPadding,
              0,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SheetDragHandle(),
                AppSize.spaceMD.gap,
                Row(
                  children: [
                    Expanded(child: Text(title, style: context.text.title)),
                    if (isEditing && editOverflowActions.isNotEmpty)
                      AppOverflowMenu(
                        buttonKey: const Key('voucher_edit_overflow_modal'),
                        actions: editOverflowActions,
                      ),
                    IconButton(
                      visualDensity: VisualDensity.compact,
                      onPressed: _closeVoucherRoute,
                      icon: const Icon(Icons.close),
                    ),
                  ],
                ),
              ],
            ),
          ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(
              AppSize.screenPadding,
              AppSize.spaceSM,
              AppSize.screenPadding,
              AppSize.spaceLG,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: AppSize.spaceLG,
              children: [
                Text(
                  contextLine,
                  style: context.text.caption.setColor(
                    context.colors.onSurfaceMuted,
                  ),
                ),
                VoucherKindTabs(
                  receiveLabel: l10n.receive,
                  spendLabel: l10n.spend,
                  returnLabel: l10n.voucherReturnTab,
                  selectedTab: kindTab,
                  enabled: !isEditing,
                  onTabChanged: (tab) {
                    final nextKind = kindForVoucherTab(
                      tab,
                      returnFlavor: returnFlavor,
                    );
                    ref.read(voucherDraftProvider.notifier).state = draft
                        .copyWith(
                          kind: nextKind,
                          clearOriginalLink: tab != 'return',
                        );
                  },
                ),
                if (kindTab == 'return' && !isEditing) ...[
                  VoucherReturnFlavorSegment(
                    spendReturnLabel: l10n.voucherSpendReturnOption,
                    clientRefundLabel: l10n.voucherClientRefundOption,
                    selected: returnFlavor,
                    enabled: !isEditing,
                    onChanged: (value) async {
                      ref.read(voucherDraftProvider.notifier).state = draft
                          .copyWith(kind: value, clearOriginalLink: true);
                      await _syncReturnMaxAmount();
                    },
                  ),
                ],
                Form(
                  key: _formKey,
                  autovalidateMode: _attemptedSubmit
                      ? AutovalidateMode.onUserInteraction
                      : AutovalidateMode.disabled,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    spacing: AppSize.spaceLG,
                    children: [
                      VoucherSelectorField(
                        label: l10n.navClients,
                        value: draft.clientLabel,
                        placeholder: l10n.voucherSelectClient,
                        enabled: !isEditing,
                        onTap: isEditing ? null : _pickClient,
                        errorMessage: _clientPickerError,
                      ),
                      if (showReturnFlow) ...[
                        if (!draft.hasLinkedOriginal)
                          VoucherSelectorField(
                            label: l10n.voucherSelectOriginalVoucher,
                            value: null,
                            placeholder: l10n.voucherSelectOriginalVoucher,
                            enabled: !isEditing,
                            onTap: isEditing ? null : _pickOriginalVoucher,
                          )
                        else if (draft.originalVoucherAmountMinor != null &&
                            draft.originalVoucherDate != null &&
                            draft.maxReturnAmountMinor != null)
                          VoucherLinkedOriginalSummaryCard(
                            returnKind: draft.kind,
                            localeCode: localeCode,
                            originalDate: draft.originalVoucherDate!,
                            originalAmountMinor:
                                draft.originalVoucherAmountMinor!,
                            maxReturnAmountMinor: draft.maxReturnAmountMinor!,
                            itemName: draft.itemLabel,
                            providerName:
                                draft.supplierLabel ?? draft.craftsmanLabel,
                            providerTypeLabel: _providerTypeLabel(
                              draft,
                              l10n,
                            ),
                            onChange: canChangeLinkedOriginal
                                ? _pickOriginalVoucher
                                : null,
                            onClear: canChangeLinkedOriginal
                                ? _clearLinkedOriginal
                                : null,
                          ),
                      ],
                      if (showRegularSpendFields) ...[
                        Text(
                          l10n.expenseCategory,
                          style: context.text.body.semiBold,
                        ),
                        VoucherExpenseSegment(
                          materialsLabel: l10n.materials,
                          laborLabel: l10n.labor,
                          selected: draft.expenseType,
                          onChanged: (value) {
                            ref
                                .read(voucherDraftProvider.notifier)
                                .state = draft.copyWith(
                              expenseType: value,
                              clearCraftsman: true,
                              clearSupplier: true,
                              clearProviderLink: true,
                            );
                            setState(() {
                              _craftsmanPickerError = null;
                              _itemPickerError = null;
                              _linkAmountCtrl.clear();
                            });
                          },
                        ),
                        VoucherSelectorField(
                          label: l10n.item,
                          value: draft.itemLabel,
                          placeholder: l10n.voucherSelectItem,
                          onTap: _pickItem,
                          errorMessage: _itemPickerError,
                        ),
                        if (draft.expenseType == 'materials')
                          VoucherSelectorField(
                            label: l10n.supplier,
                            value: draft.supplierLabel,
                            placeholder: l10n.supplier,
                            onTap: _pickSupplier,
                          ),
                        if (draft.expenseType == 'labor')
                          VoucherSelectorField(
                            label: l10n.craftsman,
                            value: draft.craftsmanLabel,
                            placeholder: l10n.voucherSelectCraftsman,
                            onTap: _pickCraftsman,
                            errorMessage: _craftsmanPickerError,
                          ),
                        if (showLinkAmount)
                          CustomTextField(
                            controller: _linkAmountCtrl,
                            label: l10n.voucherLinkAgreementAmountOptional,
                            placeholder: l10n.amountHint,
                            type: AppInputType.currency,
                            ltrValue: true,
                            suffix: Text(MoneyFormat.currencyLabel),
                            fieldHeight: AppSize.fieldHeightComfortable,
                            textInputAction: TextInputAction.next,
                          ),
                      ],
                      if (showSpendReturnManual) ...[
                        VoucherSelectorField(
                          label: l10n.item,
                          value: draft.itemLabel,
                          placeholder: l10n.voucherSelectItem,
                          onTap: _pickItem,
                          errorMessage: _itemPickerError,
                        ),
                        VoucherSelectorField(
                          label: l10n.voucherReturnProviderLabel,
                          value: draft.returnProviderLabel,
                          placeholder: l10n.voucherSelectReturnProvider,
                          onTap: _pickReturnProvider,
                          errorMessage: _returnProviderPickerError,
                        ),
                      ],
                      CustomTextField(
                        controller: _amountCtrl,
                        label: l10n.amount,
                        placeholder: l10n.amountHint,
                        type: AppInputType.currency,
                        ltrValue: true,
                        suffix: Text(MoneyFormat.currencyLabel),
                        fieldHeight: AppSize.fieldHeightComfortable,
                        textInputAction: TextInputAction.next,
                        helperText: maxReturnHint,
                        validator: (value) {
                          if (_amountApiError != null) return _amountApiError;
                          final amount = RemoteMoneyFormat.parseMajorInput(
                            value ?? '',
                          );
                          if (amount == null || amount <= 0) {
                            return l10n.voucherAmountRequired;
                          }
                          final cap = draft.maxReturnAmountMinor;
                          if (cap != null && amount > cap) {
                            return l10n.voucherReturnAmountExceedsMax;
                          }
                          return null;
                        },
                      ),
                      VoucherSelectorField(
                        key: ValueKey(txDate.toIso8601String()),
                        label: l10n.date,
                        value: _formattedDate(txDate),
                        onTap: _pickDate,
                      ),
                      Text(
                        l10n.paymentMethod,
                        style: context.text.body.semiBold,
                      ),
                      VoucherPayChips(
                        cashLabel: l10n.cash,
                        transferLabel: l10n.transfer,
                        selected: draft.method,
                        onChanged: (method) {
                          ref.read(voucherDraftProvider.notifier).state = draft
                              .copyWith(method: method);
                        },
                      ),
                      CustomTextField(
                        controller: _descCtrl,
                        label: l10n.descriptionOptional,
                        placeholder: l10n.noteOptionalHint,
                        type: AppInputType.multiline,
                        multilineHeight: 96,
                        fieldHeight: AppSize.fieldHeightComfortable,
                        textInputAction: TextInputAction.done,
                      ),
                      Text(
                        l10n.voucherReceiptPhoto,
                        style: context.text.body.semiBold,
                      ),
                      for (var i = 0; i < _receiptRows.length; i++)
                        CustomListTile(
                          leading: const Icon(Icons.photo_outlined),
                          title: l10n.voucherReceiptPhoto,
                          subtitle: p.basename(_receiptRows[i].localPath),
                          trailing: IconButton(
                            icon: const Icon(Icons.close),
                            onPressed: () => _removeReceiptAt(i),
                          ),
                          onTap: () => Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => Scaffold(
                                appBar: const CustomAppBar(),
                                body: Center(
                                  child: Image.file(
                                    File(_receiptRows[i].localPath),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      AppPressable(
                        onPressed: _openAttachChooser,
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
                                l10n.voucherAttachUploadPrompt,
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
                ),
              ],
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
              footerBottom,
            ),
            child: footerActions,
          ),
        ),
      ],
    );

    if (fullScreen) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [Expanded(child: body)],
      );
    }

    return Material(color: context.colors.surface, child: body);
  }
}
