
import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class Math2 extends StatefulWidget {
  const Math2({super.key});

  @override
  State<Math2> createState() => _Math2State();
}

class _Math2State extends State<Math2> {
  late YoutubePlayerController _controller;
  //video
  final List<String>_videoIds = [
   '8RaacdkZtoQ',
  'Ebl7uwQDRJo',
  'i8HD95d9OVE',
  'lzAzvdD3cgQ',
  'IiFRCu9GWE8',

  ];
//tilte(ចំណងជេីង)
  final List<String> _titles = [
     'ភាគទី១',
     'ភាគទី២',
     'ភាគទី៣',
     'ភាគទី៤',
     'ភាគទី៥',
  ];

@override
void initState(){
  super.initState();
  _controller =YoutubePlayerController(
    initialVideoId:_videoIds[0],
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
          'មេរៀនទី២ : លីមីតនៃអនុគមន៏',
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
          // បង្ហាញvideo
          YoutubePlayer(
            controller: _controller,
            showVideoProgressIndicator: true,
            progressIndicatorColor: Colors.amber,
            ),
          SizedBox(height: 10,),
          Expanded(
            child:ListView.builder(
              itemCount: _videoIds.length,
              itemBuilder: (context, index){
                return ListTile(
                  leading: Icon(Icons.play_circle_outline),
                  title: Text(_titles[index],
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ) ,
                  ),
                  onTap: () => _playVideo(index),
                );
              }
               ) 
            )
        ],
      ),
    );
  }
}