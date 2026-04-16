class Article {
  final int id;
  final String title;
  final String description;
  final String content;
  final String imageUrl;
  final DateTime publishedAt;

  const Article({
    required this.id,
    required this.title,
    required this.description,
    required this.content,
    required this.imageUrl,
    required this.publishedAt,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    final int id = json['id'] as int? ?? 0;
    final String body = (json['body'] as String? ?? '').trim();

    return Article(
      id: id,
      title: _capitalizeEachWord((json['title'] as String? ?? 'Tin tức mới').trim()),
      description: _buildDescription(body),
      content: _buildContent(body),
      imageUrl: 'https://picsum.photos/seed/news_$id/800/500',
      publishedAt: DateTime.now().subtract(Duration(days: id)),
    );
  }

  static String _buildDescription(String body) {
    if (body.isEmpty) return 'Chưa có mô tả cho bài viết này.';
    return body.length <= 80 ? body : '${body.substring(0, 80)}...';
  }

  static String _buildContent(String body) {
    if (body.isEmpty) return 'Chưa có nội dung chi tiết.';
    final paragraph = body.replaceAll('\n', ' ').trim();
    return '$paragraph\n\n$paragraph\n\n$paragraph';
  }

  static String _capitalizeEachWord(String value) {
    return value
        .split(' ')
        .where((word) => word.isNotEmpty)
        .map((word) => '${word[0].toUpperCase()}${word.substring(1)}')
        .join(' ');
  }
}
