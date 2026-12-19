import 'common.dart';

/// A published article, as any reader sees it. The body is empty in a list.
class PublishedBlog {
  PublishedBlog.fromJson(Json j)
      : id = j['id'],
        title = j['title'],
        slug = j['slug'],
        body = j['body'] ?? '',
        category = j['category'],
        summary = j['summary'] ?? '',
        cover = j['cover'],
        isFeatured = j['is_featured'] ?? false,
        isUnlisted = j['is_unlisted'] ?? false,
        language = j['language'],
        publishedAt = j['published_at'],
        updatedAt = j['updated_at'],
        voteCount = j['vote_count'] ?? 0,
        author = j['author'] == null ? null : BlogAuthor.fromJson(j['author']);
  final String? id;
  final String title;
  final String slug;
  final String body;
  final String category;
  final String summary;
  final String? cover;
  final bool isFeatured;
  final bool isUnlisted;
  final String? language;
  final String? publishedAt;
  final String? updatedAt;
  final int voteCount;

  /// Null when the article is by the platform itself.
  final BlogAuthor? author;
}

class BlogAuthor {
  BlogAuthor.fromJson(Json j)
      : username = j['username'],
        businessName = j['business_name'],
        profileImage = j['profile_image'],
        isVerified = j['is_verified'] ?? false;
  final String username;
  final String? businessName;
  final String? profileImage;
  final bool isVerified;
}

/// One of your own articles. [status] is DRAFT, PENDING_REVIEW, APPROVED or REJECTED.
class MyBlog {
  MyBlog.fromJson(Json j)
      : id = j['id'],
        title = j['title'],
        slug = j['slug'],
        body = j['body'] ?? '',
        category = j['category'],
        summary = j['summary'] ?? '',
        cover = j['cover'],
        isFeatured = j['is_featured'] ?? false,
        isUnlisted = j['is_unlisted'] ?? false,
        language = j['language'],
        status = j['status'],
        rejectionReason = j['rejection_reason'],
        createdAt = j['created_at'],
        updatedAt = j['updated_at'],
        publishedAt = j['published_at'];
  final String id;
  final String title;
  final String slug;
  final String body;
  final String category;
  final String summary;
  final String? cover;
  final bool isFeatured;
  final bool isUnlisted;
  final String? language;
  final String status;
  final String? rejectionReason;
  final String? createdAt;
  final String? updatedAt;
  final String? publishedAt;
}

class UploadedFile {
  UploadedFile.fromJson(Json j)
      : id = j['id'],
        file = j['file'],
        filePublicId = j['file_public_id'],
        fileType = j['file_type'],
        name = j['name'],
        description = j['description'],
        priority = j['priority'] ?? 0,
        createdAt = j['created_at'];
  final String id;

  /// The link of the stored image.
  final String file;
  final String? filePublicId;
  final String? fileType;
  final String? name;
  final String? description;
  final int priority;
  final String? createdAt;
}
