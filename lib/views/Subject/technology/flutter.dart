import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class Flutter extends StatefulWidget {
  const Flutter({super.key});

  @override
  State<Flutter> createState() => _FlutterState();
}

class _FlutterState extends State<Flutter> {
  late YoutubePlayerController _controller;

  final List<String> _videoIds = [
    'VPvVD8t02U8',
    '3kaGC_DrUnw',
    'vIIBp6xJJeA',
    'THCkkQ-V1',
    
  ];

  final List<String> _title = [
    "flutter for  Beginners1",
    "flutter for  Beginners2",
    "flutter Get x for  Beginner",
    "flutter Bloc ",
    
  ];
  @override
  void initState(){
   super.initState();
   _controller = YoutubePlayerController(
    initialVideoId: _videoIds[0],
    flags: const YoutubePlayerFlags(
       autoPlay: true,
       mute: false
    )
    );
  }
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
          "Learn Flutter",
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body:Column(
        children: [
          YoutubePlayer(
            controller:_controller,
            showVideoProgressIndicator: true,
            progressIndicatorColor: Colors.amber,
             ),
             SizedBox(height: 10,),
             Expanded(
              child: ListView.builder(
                itemCount: _videoIds.length,
                itemBuilder:(context , index){
                  return ListTile(
                    leading: Icon(Icons.play_circle_outline,color: Colors.blue,),
                    title: Text(_title[index],
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
          
                    ),
                    onTap: () => _playVideo(index),
                  );
                }
                 )
              )
        ],
      ) ,
    );
  }
}