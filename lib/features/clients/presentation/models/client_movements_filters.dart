import 'package:bnood/features/vouchers/domain/app_voucher_type.dart';

enum ClientMovementsSort { dateDesc, dateAsc }

extension ClientMovementsSortApi on ClientMovementsSort {
  String get apiValue =>
      this == ClientMovementsSort.dateAsc ? 'date_asc' : 'date_desc';
}

class ClientMovementsFilters {
  const ClientMovementsFilters({
    this.searchQuery = '',
    this.itemId,
    this.itemName,
    this.sort = ClientMovementsSort.dateDesc,
    this.from,
    this.to,
    this.typeFilter = VoucherListTypeFilter.all,
  });

  final String searchQuery;
  final String? itemId;
  final String? itemName;
  final ClientMovementsSort sort;
  final DateTime? from;
  final DateTime? to;
  final VoucherListTypeFilter typeFilter;

  bool get hasSearch => searchQuery.trim().isNotEmpty;

  bool get hasItemFilter => itemId != null && itemId!.isNotEmpty;

  bool get hasNonDefaultSort => sort != ClientMovementsSort.dateDesc;

  bool get hasDateFilter => from != null || to != null;

  bool get hasTypeFilter => typeFilter != VoucherListTypeFilter.all;

  bool get hasAnyFilter =>
      hasSearch ||
      hasItemFilter ||
      hasNonDefaultSort ||
      hasDateFilter ||
      hasTypeFilter;

  static String? formatApiDate(DateTime? date) {
    if (date == null) return null;
    final y = date.year.toString().padLeft(4, '0');
    final m = date.month.toString().padLeft(2, '0');
    final d = date.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  ClientMovementsFilters copyWith({
    String? searchQuery,
    String? itemId,
    String? itemName,
    ClientMovementsSort? sort,
    DateTime? from,
    DateTime? to,
    VoucherListTypeFilter? typeFilter,
    bool clearItem = false,
    bool clearDates = false,
    bool clearType = false,
  }) {
    return ClientMovementsFilters(
      searchQuery: searchQuery ?? this.searchQuery,
      itemId: clearItem ? null : (itemId ?? this.itemId),
      itemName: clearItem ? null : (itemName ?? this.itemName),
      sort: sort ?? this.sort,
      from: clearDates ? null : (from ?? this.from),
      to: clearDates ? null : (to ?? this.to),
      typeFilter: clearType
          ? VoucherListTypeFilter.all
          : (typeFilter ?? this.typeFilter),
    );
  }
}
