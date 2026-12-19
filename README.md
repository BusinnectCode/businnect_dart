# Businnect Dart SDK

A Dart client for the Businnect API. It works in Dart 3 and Flutter. In an app, send the calls through your own server so the token stays there.

## API Documentation

For the underlying REST API, endpoints and authentication, see the official documentation:

- API guide: https://docs.businnect.com/developers/api/
- Blog endpoints: https://docs.businnect.com/developers/blog-endpoints/
- Outbound webhooks: https://docs.businnect.com/developers/outbound-webhooks/

## Features

- Posts: Create posts, comments and nested responses, with tags, polls, AMAs, links and media. Vote and delete.
- Blog Articles: Read published articles, and write, edit and list your own.
- Image Upload: Store an image for a cover or an article and get its link.
- Group Messages: Send a message to a group you belong to.
- Outbound Webhooks: Create, update and delete endpoints, read deliveries and rotate the secret.
- Account: Your username, your communities, and revoking the token.
- Error Handling: Non-success responses throw an error with the HTTP status and the raw response body.

## API Token

Create a token in your account settings, as shown in https://docs.businnect.com/developers/create-api-token/. The API needs an active paid membership. Keep the token on your server, never in a browser or an app.

## Installation

```bash
dart pub add businnect
```

## Quick Start

### Initialize the Client

```dart
import 'dart:io';
import 'package:businnect/businnect.dart';

final client = createClient(apiToken: Platform.environment['BUSINNECT_API_TOKEN']!);
```

### Create a Post

```dart
final post = await client.micropost.create(
  title: 'We just launched',
  body: 'Our new product is live.',
  tags: ['product'],
);
print('${post.publicId} ${post.link}');
```

### Comment, Vote and Delete

```dart
await client.micropost.create(body: 'Thank you all.', parentMicropostPublicId: post.publicId);
await client.micropost.vote(post.publicId);
await client.micropost.delete(post.publicId);
```

### Write a Blog Article

```dart
final cover = await client.file.upload(await File('cover.png').readAsBytes(), mimeType: 'image/png');
final article = await client.blog.create(
  title: 'How we started',
  category: 'GUIDE',
  body: '# Our first month',
  coverImage: cover.file,
  submitForReview: false,
);
final published = await client.blog.list(language: 'EN', limit: 10);
```

Set the review field to true to publish at once. With false the article stays a private draft.

### Receive Webhooks

```dart
final endpoint = await client.webhook.create(
  name: 'My server',
  url: 'https://example.com/webhooks',
  eventTypes: ['COMMENT_CREATED'],
);
print(endpoint.secret);
```

Store the secret when it is created. Later reads leave it out.

## Error Handling

```dart
try {
  await client.account.me();
} on BusinnectApiError catch (e) {
  print('${e.status} ${e.message} ${e.body}');
}
```

`401` means the token is not valid, `402` means there is no active paid membership, `422` means a field is not accepted, and `429` means too many requests.

## Rate Limits

Each token may send 60 requests per minute.

## Tests

```bash
dart pub get
dart test
```

The tests use a local mock and send nothing to Businnect. Set `BUSINNECT_TEST_TOKEN` to also run one live test, which only reads your username.

## License

MIT
