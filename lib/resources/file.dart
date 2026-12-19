import 'dart:convert';

import 'package:http/http.dart' as http;

import '../businnect.dart';

class FileResource {
  FileResource(this._client);
  final BusinnectClient _client;

  /// Stores an image and returns its link, for a blog cover or an image inside an article.
  Future<UploadedFile> upload(
    List<int> data, {
    String mimeType = 'image/png',
  }) async {
    final req = http.MultipartRequest(
      'POST',
      _client.uri('/api/v1/client/file'),
    )..fields['file'] = 'data:$mimeType;base64,${base64Encode(data)}';
    return UploadedFile.fromJson(await _client.send(req));
  }
}
