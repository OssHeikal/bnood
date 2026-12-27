import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'contact_api.dart';
import 'contact_info.dart';

final contactApiProvider = Provider<ContactApi>((ref) {
  final api = ContactApi();
  ref.onDispose(api.close);
  return api;
});

final contactInfoProvider = FutureProvider<ContactInfo>((ref) async {
  try {
    return await ref.read(contactApiProvider).fetchInfo();
  } catch (_) {
    return ContactInfo.defaults;
  }
});