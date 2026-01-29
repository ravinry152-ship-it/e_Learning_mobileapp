import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class MathVideo extends StatefulWidget {
  const MathVideo({super.key});

  @override
  State<MathVideo> createState() => _MathVideoState();
}

class _MathVideoState extends State<MathVideo> {
  late YoutubePlayerController _controller;

  final List<String> _videoIds = [
    'N31EpoHeTrM',   
    'zJZtUDqQp6A',
    '8RaacdkZtoQ', 
    'QGKh2TZexSE',
    'WoKV8jrItvw',
    'b_o59tp3YsI',
    'dpAD7bB9jkQ',
   
  ];

  final List<String> _titles = [
    "ចំនួនកុំផ្លិចភាគទី១",
    "ចំនួនកុំផ្លិចភាគទី២",
    "លីមីតនៃអនុគមន៏",
    "ដេរីវេន៏នៃអនុគមន៏",
    "សមឺការឌីផេរ៉ង់ស្យែល",
    "អនុគមន៏ត្រៀមបាក់ឌុក",
    "ប្រូបាប",
   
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

  void _playVideo(int index) {
    if (_videoIds[index].isEmpty) return;

    setState(() {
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
        title: const Text(
          "Math Videos Learning",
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
          YoutubePlayer(
            controller: _controller,
            showVideoProgressIndicator: true,
            progressIndicatorColor: Colors.amber,
          ),
          const SizedBox(height: 10),
          Expanded(
            child: ListView.builder(
              itemCount: _videoIds.length,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: const Icon(Icons.play_circle_outline),
                  title: Text(_titles[index].isEmpty ? "No Title" : _titles[index],
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.bold
                  ),
                  ),
                  onTap: () => _playVideo(index),
                );
              },
            ),
          )
        ],
      ),
    );
  }
}
