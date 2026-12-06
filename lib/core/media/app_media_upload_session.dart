class AppMediaUploadSession {
  const AppMediaUploadSession({
    required this.assetId,
    required this.uploadUrl,
    required this.uploadMethod,
    required this.uploadHeaders,
    required this.expiresAt,
    this.thumbUploadUrl,
    this.thumbUploadMethod,
    this.thumbUploadHeaders,
  });

  final String assetId;
  final String uploadUrl;
  final String uploadMethod;
  final Map<String, String> uploadHeaders;
  final String? thumbUploadUrl;
  final String? thumbUploadMethod;
  final Map<String, String>? thumbUploadHeaders;
  final String expiresAt;

  factory AppMediaUploadSession.fromJson(Map<String, dynamic> json) {
    final headersRaw = json['upload_headers'];
    final headers = <String, String>{};
    if (headersRaw is Map) {
      headersRaw.forEach((key, value) {
        if (key is String && value != null) {
          headers[key] = value.toString();
        }
      });
    }

    Map<String, String>? thumbHeaders;
    final thumbHeadersRaw = json['thumb_upload_headers'];
    if (thumbHeadersRaw is Map) {
      thumbHeaders = {};
      thumbHeadersRaw.forEach((key, value) {
        if (key is String && value != null) {
          thumbHeaders![key] = value.toString();
        }
      });
    }

    return AppMediaUploadSession(
      assetId: json['asset_id'] as String,
      uploadUrl: json['upload_url'] as String,
      uploadMethod: (json['upload_method'] as String?) ?? 'PUT',
      uploadHeaders: headers,
      thumbUploadUrl: json['thumb_upload_url'] as String?,
      thumbUploadMethod: json['thumb_upload_method'] as String?,
      thumbUploadHeaders: thumbHeaders,
      expiresAt: json['expires_at'] as String,
    );
  }
}