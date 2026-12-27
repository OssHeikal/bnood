import 'app_media_upload_headers.dart';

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
    final headers = parseMediaUploadHeaders(
      json['upload_headers'] as Map<dynamic, dynamic>?,
    );

    Map<String, String>? thumbHeaders;
    final thumbHeadersRaw = json['thumb_upload_headers'];
    if (thumbHeadersRaw is Map) {
      thumbHeaders = parseMediaUploadHeaders(thumbHeadersRaw);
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