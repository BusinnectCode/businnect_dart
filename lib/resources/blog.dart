import '../businnect.dart';

class BlogResource {
  BlogResource(this._client);
  final BusinnectClient _client;
  static const _path = '/api/v1/client/blog';

  /// Lists published articles. This is public data, read through the public route.
  Future<Page<PublishedBlog>> list({
    String? title,
    String? category,
    String? language,
    int? skip,
    int? limit,
  }) async =>
      Page.fromJson(
        await _client.call(
          'GET',
          '/api/public/admin/blog/list',
          query: {
            'title': title,
            'category': category,
            'language': language,
            'skip': skip,
            'limit': limit,
          },
        ),
        PublishedBlog.fromJson,
      );

  /// Reads one published article, or null when there is none with this slug.
  Future<PublishedBlog?> get(String slug) async {
    final j = await _client.call(
      'GET',
      '/api/public/admin/blog',
      query: {'slug': slug},
    );
    return j == null ? null : PublishedBlog.fromJson(j);
  }

  /// Writes an article of your own. The body is Markdown.
  ///
  /// [submitForReview] true publishes at once, false keeps a private draft. [coverImage] is a link, such as the one from
  /// `file.upload`, or a base64 data URL.
  Future<MyBlog> create({
    required String title,
    required String category,
    required String body,
    String? coverImage,
    bool submitForReview = false,
    bool? isUnlisted,
    String? language,
  }) async =>
      MyBlog.fromJson(
        await _client.call(
          'POST',
          _path,
          json: {
            'title': title,
            'category': category,
            'body': body,
            'cover_image': coverImage,
            'submit_for_review': submitForReview,
            'is_unlisted': isUnlisted,
            'language': language,
          },
        ),
      );

  /// Edits an article of your own. Title, category and body are sent in full, and [submitForReview] decides the new status.
  Future<MyBlog> update({
    required String id,
    required String title,
    required String category,
    required String body,
    required bool submitForReview,
    String? coverImage,
    bool? isUnlisted,
    String? language,
  }) async =>
      MyBlog.fromJson(
        await _client.call(
          'PATCH',
          _path,
          json: {
            'id': id,
            'title': title,
            'category': category,
            'body': body,
            'cover_image': coverImage,
            'submit_for_review': submitForReview,
            'is_unlisted': isUnlisted,
            'language': language,
          },
        ),
      );

  /// Lists your own articles in every status, newest first.
  Future<Page<MyBlog>> listMine({int? skip, int? limit}) async => Page.fromJson(
        await _client.call(
          'GET',
          '$_path/list',
          query: {'skip': skip, 'limit': limit},
        ),
        MyBlog.fromJson,
      );
}
