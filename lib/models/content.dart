class Content {
  final int id;
  final String title;
  final String subtitle;
  final String imageUrl;

  Content({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.imageUrl,
  });

  // The factory translates the raw JSON from your backend into this safe Dart object
  factory Content.fromJson(Map<String, dynamic> json) {
    return Content(
      id: int.parse(
        json['id'].toString(),
      ), // Safely handles both int and String IDs
      title: json['title'] ?? 'Unknown Project',
      subtitle: json['subtitle'] ?? 'No description provided',
      imageUrl:
          json['image_url'] ??
          'https://via.placeholder.com/400x200', // Fallback image if null
    );
  }
}
