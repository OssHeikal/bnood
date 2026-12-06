import '../services/config/api_config.dart';

/// Resolves an upload URL from the media API (relative signed path or absolute R2).
String resolveMediaUploadUrl(String uploadUrl) {
  if (uploadUrl.startsWith('http://') || uploadUrl.startsWith('https://')) {
    return uploadUrl;
  }

  final base = Uri.parse(ApiConfig.baseUrl);
  final authority = base.hasPort ? '${base.host}:${base.port}' : base.host;

  if (uploadUrl.startsWith('/api')) {
    return '${base.scheme}://$authority$uploadUrl';
  }

  final normalizedBase = ApiConfig.baseUrl.endsWith('/')
      ? ApiConfig.baseUrl.substring(0, ApiConfig.baseUrl.length - 1)
      : ApiConfig.baseUrl;
  final normalizedPath = uploadUrl.startsWith('/') ? uploadUrl : '/$uploadUrl';
  return '$normalizedBase$normalizedPath';
}