/*import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/video_model.dart';

class VideoService {
  Future<List<VideoModel>> getVideos() async {
    final url = Uri.parse("https://yourapi.com/videos");

    final res = await http.get(url);

    if (res.statusCode == 200) {
      final jsonData = jsonDecode(res.body);
      List videos = jsonData["videos"];

      return videos.map((v) => VideoModel.fromJson(v)).toList();
    } else {
      throw Exception("Failed to load videos");
    }
  }
}*/
