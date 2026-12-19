import 'dart:convert';

import 'package:test/test.dart';

import 'mock.dart';

const blog =
    '{"id":"$id","title":"T","slug":"t","body":"B","category":"GUIDE","status":"DRAFT","vote_count":2}';

void main() {
  test('published articles come from the public route', () async {
    final r = await mock(
      200,
      page(blog),
    ).blog.list(category: 'GUIDE', language: 'EN', limit: 5);
    expect(r.list[0].voteCount, 2);
    expect(
      line,
      'GET /api/public/admin/blog/list?category=GUIDE&language=EN&limit=5',
    );
    expect(await mock(200, 'null').blog.get('none'), isNull);
    expect(line, 'GET /api/public/admin/blog?slug=none');
  });

  test('own articles', () async {
    final b = await mock(
      201,
      blog,
    ).blog.create(title: 'T', category: 'GUIDE', body: 'B');
    expect(b.status, 'DRAFT');
    expect(line, 'POST /api/v1/client/blog');
    expect(
      body,
      '{"title":"T","category":"GUIDE","body":"B","submit_for_review":false}',
    );
    await mock(200, blog).blog.update(
          id: id,
          title: 'T',
          category: 'GUIDE',
          body: 'B',
          submitForReview: true,
        );
    expect(line, 'PATCH /api/v1/client/blog');
    expect(jsonDecode(body)['id'], id);
    final mine = await mock(200, page(blog)).blog.listMine(skip: 0, limit: 20);
    expect(mine.list[0].id, id);
    expect(line, 'GET /api/v1/client/blog/list?skip=0&limit=20');
  });

  test('upload sends the image as a base64 data URL', () async {
    final f = await mock(
      201,
      '{"id":"1","file":"https://x.test/a.png"}',
    ).file.upload([97, 98, 99], mimeType: 'image/jpeg');
    expect(f.file, 'https://x.test/a.png');
    expect(line, 'POST /api/v1/client/file');
    expect(body, contains(field('file', 'data:image/jpeg;base64,YWJj')));
  });
}
