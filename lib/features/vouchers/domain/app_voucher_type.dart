/// API voucher `type` values and display/validation helpers.
abstract final class AppVoucherTypes {
  static const receive = 'receive';
  static const spend = 'spend';
  static const spendReturn = 'spend_return';
  static const clientRefund = 'client_refund';

  /// List filter query param (`receive` | `spend` | `return`).
  static const listFilterReturn = 'return';

  static bool isKnown(String? type) {
    switch (type) {
      case receive:
      case spend:
      case spendReturn:
      case clientRefund:
        return true;
      default:
        return false;
    }
  }

  static String normalize(String? raw) {
    if (raw == null || raw.isEmpty) return receive;
    return isKnown(raw) ? raw : raw;
  }

  static bool isReturn(String? type) =>
      type == spendReturn || type == clientRefund;

  static bool isInboundCash(String? type) =>
      type == receive || type == spendReturn;

  static bool isOutboundCash(String? type) =>
      type == spend || type == clientRefund;

  static bool usesSpendEntryFields(String? type) =>
      type == spend || type == spendReturn;

  static bool usesReceiveEntryFields(String? type) =>
      type == receive || type == clientRefund;

  static String originalTypeForLinkedReturn(String returnType) {
    switch (returnType) {
      case spendReturn:
        return spend;
      case clientRefund:
        return receive;
      default:
        return spend;
    }
  }
}

enum VoucherListTypeFilter { all, receive, spend, returns }

extension VoucherListTypeFilterApi on VoucherListTypeFilter {
  static VoucherListTypeFilter fromQueryParam(String? value) {
    switch (value) {
      case AppVoucherTypes.receive:
        return VoucherListTypeFilter.receive;
      case AppVoucherTypes.spend:
        return VoucherListTypeFilter.spend;
      case AppVoucherTypes.listFilterReturn:
        return VoucherListTypeFilter.returns;
      default:
        return VoucherListTypeFilter.all;
    }
  }

  String? get queryParam {
    switch (this) {
      case VoucherListTypeFilter.all:
        return null;
      case VoucherListTypeFilter.receive:
        return AppVoucherTypes.receive;
      case VoucherListTypeFilter.spend:
        return AppVoucherTypes.spend;
      case VoucherListTypeFilter.returns:
        return AppVoucherTypes.listFilterReturn;
    }
  }
}