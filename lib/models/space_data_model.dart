class SpaceData {
  final int id;
  final String title;
  final String? imageUrl;    
  final String? newsSite;
  final String? summary;
  final String? publishedAt;
  final String? url;         

  SpaceData({
    required this.id,
    required this.title,
    this.imageUrl,
    this.newsSite,
    this.summary,
    this.publishedAt,
    this.url,
  });

  factory SpaceData.fromJson(Map<String, dynamic> json) {
    return SpaceData(
      id: json['id'] ?? 0, 
      title: json['title'] ?? "No Title",
      
      imageUrl: json['image_url'], 
      newsSite: json['news_site'],
      summary: json['summary'],
      publishedAt: json['published_at'],
      url: json['url'],
    );
  }
}