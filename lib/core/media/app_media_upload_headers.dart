/// Parses `upload_headers` from the media API for presigned PUT/POST.
Map<String, String> parseMediaUploadHeaders(dynamic raw) {
  if (raw == null || raw is! Map) {
    return {};
  }

  const blocked = {'host', 'connection', 'user-agent', 'transfer-encoding'};
  final out = <String, String>{};

  raw.forEach((key, value) {
    if (key is! String) {
      return;
    }
    if (blocked.contains(key.toLowerCase())) {
      return;
    }

    String? scalar;
    if (value is String) {
      scalar = value;
    } else if (value is List && value.isNotEmpty) {
      final first = value.first;
      if (first is String) {
        scalar = first;
      } else if (first != null) {
        scalar = first.toString();
      }
    } else if (value is num) {
      scalar = value.toString();
    }

    final trimmed = scalar?.trim() ?? '';
    if (trimmed.isNotEmpty) {
      out[key] = trimmed;
    }
  });

  return out;
}