import 'dart:convert';

String? userIdFromToken(String token) {
  try {
    final parts = token.split('.');
    if (parts.length != 3) return null;

    final payload =
        utf8.decode(base64Url.decode(base64Url.normalize(parts[1])));
    final json = jsonDecode(payload);
    final id = json is Map<String, dynamic> ? json['id'] : null;

    return id is String && id.isNotEmpty ? id : null;
  } catch (_) {
    return null;
  }
}