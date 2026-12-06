import 'package:bnood/features/vouchers/data/app_voucher_record.dart';
import 'package:bnood/features/vouchers/data/vouchers_repository.dart';
import 'package:bnood/features/vouchers/domain/voucher_return_amount.dart';
import 'package:bnood/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/domain/formatting/display_digits.dart';
import '../../../../core/domain/money/remote_money_format.dart';
import '../../../../core/services/config/extensions/num_extensions.dart';
import '../../../../core/services/config/theme/app_colors.dart';
import '../../../../core/services/config/theme/app_shape.dart';
import '../../../../core/services/config/theme/app_size.dart';
import '../../../../core/ui/widgets/app_amount.dart';
import '../../../../core/ui/widgets/app_card.dart';
import '../../../../core/ui/widgets/app_fallback.dart';
import '../../../../core/ui/widgets/app_pressable.dart';
import '../../../../core/ui/widgets/custom_text_field.dart';
import '../../../../core/ui/widgets/sheet_drag_handle.dart';
import 'package:bnood/features/home/presentation/widgets/home_foundation_scope.dart';

class OriginalVoucherPickerRow {
  const OriginalVoucherPickerRow({
    required this.voucher,
    required this.returnableMinor,
  });

  final AppVoucher voucher;
  final int returnableMinor;

  bool get selectable => returnableMinor > 0;
}

Future<List<OriginalVoucherPickerRow>> loadOriginalVoucherPickerRows({
  required VouchersRepository repo,
  required String clientId,
  required String linkType,
  String? excludeReturnVoucherId,
}) async {
  final page = await repo.listClientVouchers(
    clientId: clientId,
    type: linkType,
    perPage: 50,
  );
  final returns = await repo.listAllClientVouchers(clientId, type: 'return');
  final linkedByOriginal = <String, List<int>>{};
  for (final ret in returns) {
    final originalId = ret.originalVoucherId;
    if (originalId == null || originalId.isEmpty) continue;
    if (excludeReturnVoucherId != null && ret.id == excludeReturnVoucherId) {
      continue;
    }
    linkedByOriginal.putIfAbsent(originalId, () => []).add(ret.amountMinor);
  }
  return [
    for (final voucher in page.items)
      OriginalVoucherPickerRow(
        voucher: voucher,
        returnableMinor: maxReturnableAmountMinor(
          originalAmountMinor: voucher.amountMinor,
          linkedReturnAmounts: linkedByOriginal[voucher.id] ?? const [],
        ),
      ),
  ];
}

@visibleForTesting
bool originalVoucherPickerRowMatchesQuery(
  OriginalVoucherPickerRow row,
  String query,
  String localeCode,
) {
  final trimmed = query.trim();
  if (trimmed.isEmpty) return true;
  final q = trimmed.toLowerCase();
  final amountOriginal = RemoteMoneyFormat.formatMinor(
    row.voucher.amountMinor,
    locale: localeCode == 'ar' ? 'ar' : 'en',
  );
  final amountReturnable = RemoteMoneyFormat.formatMinor(
    row.returnableMinor,
    locale: localeCode == 'ar' ? 'ar' : 'en',
  );
  final fields = <String?>[
    row.voucher.itemName,
    row.voucher.providerName,
    row.voucher.description,
    amountOriginal,
    amountReturnable,
    DisplayDigits.toWesternDigits(amountOriginal),
    DisplayDigits.toWesternDigits(amountReturnable),
  ];
  return fields.any(
    (value) => value != null && value.toLowerCase().contains(q),
  );
}

Future<AppVoucher?> showVoucherOriginalPickerSheet({
  required BuildContext context,
  required List<OriginalVoucherPickerRow> rows,
  required String localeCode,
  String? selectedOriginalId,
}) {
  return showModalBottomSheet<AppVoucher>(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (ctx) => _VoucherOriginalPickerSheet(
      rows: rows,
      localeCode: localeCode,
      selectedOriginalId: selectedOriginalId,
    ),
  );
}

class _VoucherOriginalPickerSheet extends StatefulWidget {
  const _VoucherOriginalPickerSheet({
    required this.rows,
    required this.localeCode,
    this.selectedOriginalId,
  });

  final List<OriginalVoucherPickerRow> rows;
  final String localeCode;
  final String? selectedOriginalId;

  @override
  State<_VoucherOriginalPickerSheet> createState() =>
      _VoucherOriginalPickerSheetState();
}

class _VoucherOriginalPickerSheetState extends State<_VoucherOriginalPickerSheet> {
  final _searchController = TextEditingController();
  String? _itemFilterId;
  late String _query;

  @override
  void initState() {
    super.initState();
    _query = '';
    _searchController.addListener(() {
      setState(() => _query = _searchController.text);
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Map<String, String> get _itemOptions {
    final map = <String, String>{};
    for (final row in widget.rows) {
      final id = row.voucher.itemId;
      final name = row.voucher.itemName?.trim();
      if (id != null && id.isNotEmpty && name != null && name.isNotEmpty) {
        map[id] = name;
      }
    }
    return map;
  }

  List<OriginalVoucherPickerRow> get _filteredRows {
    return widget.rows.where((row) {
      if (_itemFilterId != null && row.voucher.itemId != _itemFilterId) {
        return false;
      }
      return originalVoucherPickerRowMatchesQuery(
        row,
        _query,
        widget.localeCode,
      );
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final media = MediaQuery.of(context);
    final sheetHeight = media.size.height * 0.85;
    final colors = context.colors;
    final itemOptions = _itemOptions;
    final filtered = _filteredRows;

    return HomeFoundationScope(
      child: Padding(
        padding: EdgeInsets.only(bottom: media.viewInsets.bottom),
        child: Align(
          alignment: Alignment.bottomCenter,
          child: Material(
            color: colors.surface,
            shape: AppShape.sheetMobileTop(radius: AppSize.radiusLG),
            clipBehavior: Clip.antiAlias,
            child: SizedBox(
              height: sheetHeight,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(top: AppSize.spaceSM),
                    child: SheetDragHandle(),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      AppSize.screenPadding,
                      AppSize.spaceMD,
                      AppSize.spaceSM,
                      AppSize.spaceSM,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            l10n.voucherSelectOriginalVoucher,
                            style: context.text.title,
                            textAlign: TextAlign.start,
                          ),
                        ),
                        IconButton(
                          visualDensity: VisualDensity.compact,
                          onPressed: () => Navigator.pop(context),
                          icon: Icon(
                            Icons.close,
                            color: colors.onSurfaceMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSize.screenPadding,
                    ),
                    child: CustomTextField.search(
                      controller: _searchController,
                      placeholder: l10n.voucherOriginalPickerSearchHint,
                    ),
                  ),
                  if (itemOptions.isNotEmpty) ...[
                    AppSize.spaceSM.gap,
                    SizedBox(
                      height: AppSize.buttonHeightSmall,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSize.screenPadding,
                        ),
                        children: [
                          _ItemFilterChip(
                            label: l10n.movementsTypeFilterAll,
                            selected: _itemFilterId == null,
                            onTap: () => setState(() => _itemFilterId = null),
                          ),
                          for (final entry
                              in itemOptions.entries.toList()
                                ..sort((a, b) => a.value.compareTo(b.value))) ...[
                            const SizedBox(width: AppSize.spaceSM),
                            _ItemFilterChip(
                              label: entry.value,
                              selected: _itemFilterId == entry.key,
                              onTap: () =>
                                  setState(() => _itemFilterId = entry.key),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                  AppSize.spaceSM.gap,
                  Expanded(
                    child: filtered.isEmpty
                        ? Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSize.screenPadding,
                            ),
                            child: AppFallback.section(
                              icon: Icons.search_off_outlined,
                              title: l10n.voucherOriginalPickerNoResults,
                            ),
                          )
                        : ListView.separated(
                            padding: const EdgeInsets.fromLTRB(
                              AppSize.screenPadding,
                              0,
                              AppSize.screenPadding,
                              AppSize.spaceLG,
                            ),
                            itemCount: filtered.length,
                            separatorBuilder: (context, index) =>
                                AppSize.spaceSM.gap,
                            itemBuilder: (context, index) {
                              final row = filtered[index];
                              return _OriginalVoucherCard(
                                row: row,
                                localeCode: widget.localeCode,
                                selected: row.voucher.id ==
                                    widget.selectedOriginalId,
                                onTap: row.selectable
                                    ? () => Navigator.pop(
                                          context,
                                          row.voucher,
                                        )
                                    : null,
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ItemFilterChip extends StatelessWidget {
  const _ItemFilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final text = context.text;
    return Material(
      color: selected ? colors.primary : colors.surface,
      shape: AppShape.superellipse(radius: AppSize.radiusSM),
      clipBehavior: Clip.antiAlias,
      child: AppPressable(
        onPressed: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            minHeight: AppSize.buttonHeightSmall,
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSize.spaceMD),
            child: Center(
              child: Text(
                label,
                style: text.bodyEmphasis.copyWith(
                  color: selected ? colors.onPrimary : colors.onSurfaceMuted,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _OriginalVoucherCard extends StatelessWidget {
  const _OriginalVoucherCard({
    required this.row,
    required this.localeCode,
    required this.selected,
    this.onTap,
  });

  final OriginalVoucherPickerRow row;
  final String localeCode;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.colors;
    final text = context.text;
    final voucher = row.voucher;
    final enabled = onTap != null;
    final dateLabel = DisplayDigits.toWesternDigits(
      DateFormat.yMMMd(localeCode == 'ar' ? 'ar_EG' : 'en_US')
          .format(voucher.voucherDate.toLocal()),
    );
    final title = voucher.itemName?.trim().isNotEmpty == true
        ? voucher.itemName!.trim()
        : voucher.description?.trim().isNotEmpty == true
        ? voucher.description!.trim()
        : dateLabel;

    return Opacity(
      opacity: enabled ? 1 : 0.45,
      child: AppCard(
        padding: const EdgeInsets.all(AppSize.spaceMD),
        onTap: onTap,
        borderColor: selected ? colors.primary : null,
        borderWidth: selected ? AppSize.borderWidthHairline * 2 : 0,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSize.spaceXS,
          children: [
                  Text(
                    title,
                    style: text.bodyEmphasis.copyWith(
                      color: enabled
                          ? colors.onSurface
                          : colors.onSurfaceMuted,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (voucher.providerName != null &&
                      voucher.providerName!.trim().isNotEmpty)
                    Text(
                      voucher.providerName!.trim(),
                      style: text.caption.copyWith(
                        color: colors.onSurfaceMuted,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  Text(
                    dateLabel,
                    style: text.caption.copyWith(
                      color: colors.onSurfaceMuted,
                    ),
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          l10n.voucherOriginalAmountLabel,
                          style: text.caption.copyWith(
                            color: colors.onSurfaceMuted,
                          ),
                        ),
                      ),
                      AppAmount(
                        piastres: voucher.amountMinor,
                        role: AppAmountRole.spend,
                        size: AppAmountSize.small,
                        localeCode: localeCode,
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          l10n.voucherAvailableToReturn,
                          style: text.bodyEmphasis.copyWith(
                            color: enabled ? colors.primary : colors.muted,
                          ),
                        ),
                      ),
                      AppAmount(
                        piastres: row.returnableMinor,
                        role: AppAmountRole.receive,
                        size: AppAmountSize.small,
                        localeCode: localeCode,
                      ),
                    ],
                  ),
          ],
        ),
      ),
    );
  }
}