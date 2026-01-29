import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class AIOrML extends StatefulWidget {
  const AIOrML({super.key});

  @override
  State<AIOrML> createState() => _AIOrMLState();
}

class _AIOrMLState extends State<AIOrML> {
  late YoutubePlayerController _controller;
  int _currentIndex = 0;

  final List<String> _videoIds = [
    'N8svLoC2eNA',
    'hhGPiDrUe1c',
    '1fcfZ_Ne8ok',
  ];
  @override
  void initState() {
    super.initState();
    _controller = YoutubePlayerController(
      initialVideoId: _videoIds[0],
      flags: const YoutubePlayerFlags(
        autoPlay: true,
        mute: false,
      ),
    );
  }
  void _playVideo(int index){
    setState(() {
      _currentIndex = index;
      _controller.load(_videoIds[index]);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'AI or ML Videos Learning',
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
          
        ),
        backgroundColor: Colors.blueAccent,
        centerTitle: true,
      ),
 body: Column(
        children: [
          // Player at top
          YoutubePlayer(
            controller: _controller,
            showVideoProgressIndicator: true,
            progressIndicatorColor: Colors.amber,
          ),
          const SizedBox(height: 10),
          // List of videos
          Expanded(
            child: ListView.builder(
              itemCount: _videoIds.length,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: Icon(Icons.play_circle_outline),
                  title: Text('Video ${index + 1}'),
                  selected: index == _currentIndex,
                  onTap: () => _playVideo(index),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}