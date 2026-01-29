import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class Python extends StatefulWidget {
  const Python({super.key});

  @override
  State<Python> createState() => _PythonState();
}

class _PythonState extends State<Python> {
  late YoutubePlayerController _controller;

  // List of video IDs
  final List<String> _videoIds = [
    'dDtCetlklAQ',
    'ix9cRaBkVe0',
    '_uQrJ0TkZlc',
  ];

  // Current playing index
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _controller = YoutubePlayerController(
      initialVideoId: _videoIds[_currentIndex],
      flags: const YoutubePlayerFlags(
        autoPlay: true,
        mute: false,
      ),
    );
  }

  void _playVideo(int index) {
    setState(() {
      _currentIndex = index;
      _controller.load(_videoIds[_currentIndex]); // load new video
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
        title: const Text('Python Videos'),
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
