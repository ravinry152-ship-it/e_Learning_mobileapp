import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class Linux extends StatefulWidget {
  const Linux({super.key});

  @override
  State<Linux> createState() => _LinuxState();
}

class _LinuxState extends State<Linux> {
  late YoutubePlayerController _controller;
 final List<String> _videoIds = [
   "sWbUDq4S6Y8",
   "v392lEyM29A",
   "VbEx7B_PTOE",
   "UCr04qIB7uc",
  ];

  final List<String>_titles = [
    "Introduction to Linux",
    "Learn Linux - The Full Course",
    "Linux for Hacker",
    "Linux System ",
  ];
  @override
  void initState(){
    super.initState();
    _controller = YoutubePlayerController(
      initialVideoId:_videoIds[0],
      flags: const YoutubePlayerFlags(
        autoPlay: true,
        mute: false
      )
       );
  }
  // ignore: unused_element
  void _playVideo(int index){
    if(_videoIds[index].isEmpty) return;
    setState(() {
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
          'Learn Linux',
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: Column(
        children: [
          YoutubePlayer(
            controller: _controller,
            showVideoProgressIndicator: true,
            progressIndicatorColor: Colors.amber,
             ),
             SizedBox(height: 10,),
             Expanded(
              child:ListView.builder(
                itemCount: _videoIds.length,
                itemBuilder:(context ,index){
                  return ListTile(
                     leading: const Icon(Icons.play_circle_outline,color: Colors.blueAccent,),
                     title: Text(_titles[index],
                     style: TextStyle(
                      color: Colors.black,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                     ),
                     ),
                  );
                }
                 )
               )
        ],
      ),
    );
  }
}