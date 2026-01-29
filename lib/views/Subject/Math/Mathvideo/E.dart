

import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class Math5 extends StatefulWidget {
  const Math5({super.key});

  @override
  State<Math5> createState() => _Math2State();
}

class _Math2State extends State<Math5> {
  late YoutubePlayerController _controller;
  //video
  final List<String>_videoIds = [
    'Vlq1pcyejO4',
    'hev8-YcnZoU',
    'RXAQfkCtYPY',
    'f2stkC7_dKI',
    "SdlojF5ngyA",
    "TtVXJEFelo4",
    "Vlq1pcyejO4",
    "Q0dHHI9cK_g",
    "SqLsyen8Avg",

  ];
//tilte(ចំណងជេីង)
  final List<String> _titles = [
     'ប៉ារ៉ាប៉ូល(ភាគទី១)',
     'ប៉ារ៉ាប៉ូល(ភាគទី២)',
     'ប៉ារ៉ាប៉ូល(ភាគទី៣)',
     'អេលីប(ភាគទី១)',
     'អេលីប(ភាគទី២)',
     'អេលីប(ភាគទី៣)',
     "អុីពែប៉ូល(ភាគទី១)",
     "អុីពែប៉ូល(ភាគទី២)",
     "អុីពែប៉ូល(ភាគទី៣)",
    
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
          'មេរៀនទី៥ : កោនិក',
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