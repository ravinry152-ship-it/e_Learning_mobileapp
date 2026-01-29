
import"package:flutter/material.dart";
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class Backend extends StatefulWidget {
  const Backend({super.key});

  @override
  State<Backend> createState() => _BackendState();
}

class _BackendState extends State<Backend> {
  late YoutubePlayerController _controller;
  int _currentIndex =0 ;

final List<String> _videoIds = [
  '3gpo9piG12E',
  'AsaalVBX7FA',
  'Jl9OKQ92SJU',
  'PL78RhpUUKSwfeSOOwfE9x6l5jTjn5LbY3',
];
 final List<String> _titles = [
    "Django Basic Tutorial",
    "C# Full Couse",
    "Java SpringBoot FullCouse",
    "Node.js Full Course",
  ];
  @override
  void initState(){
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
  void dispose(){
    _controller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
            appBar: AppBar(
        title: Text(
          'web Application Videos Learning',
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
                  title: Text(_titles[index]),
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