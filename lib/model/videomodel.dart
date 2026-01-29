class VideoModel {
  final String title;
  final String thumbnail;
  final String url;

  VideoModel({
    required this.title,
    required this.thumbnail,
    required this.url,
  });

  factory VideoModel.fromJson(Map<String, dynamic> json) {
    return VideoModel(
      title: json['title'],
      thumbnail: json['thumbnail'],
      url: json['url'],
    );
  }
}
