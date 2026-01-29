
import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class Math1 extends StatefulWidget {
  const Math1({super.key});

  @override
  State<Math1> createState() => _Math1State();
}

class _Math1State extends State<Math1> {
  late YoutubePlayerController _controller;// គ្រប់គ្រងវីដេអូ YouTube

  final List<String> _videoIds = [
    'zJZtUDqQp6A',
    '95ujRerY9Ig',
    'cLrYs9sYKgA', 
    '8uYy4HkVga4',
    ];

  final List<String> _titles =[
   'ភាគទី១',
   'ភាគទី២',
   'ភាគទី៣',
   'ភាគទី៤',
  ];
  @override
  void initState(){
    super.initState();
    _controller = YoutubePlayerController(
      initialVideoId:_videoIds[0],// យកវីដេអូទីមួយ,
      flags: const YoutubePlayerFlags(
        autoPlay: true,//ចាប់ផ្តើមលេងដោយស្វ័យប្រវត្តិ
        mute: false//មិនបិទសំឡេង
      )
       );
  }
  void _playVideo(int index){
    if(_videoIds[index].isEmpty) return;//ពិនិន្យមេីលID
    setState(() {
      _controller.load(_videoIds[index]);// ផ្លាស់ប្តូរទៅវីដេអូថ្មី
    });

  }
  @override
  void dispose(){
    _controller.dispose();//បិទ controller ពេលចាកចេញ
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
       appBar: AppBar(
        title: Text(
          'មេរៀនទី១  : ចំនួនកុំផ្លិច ',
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
          //ចាប់ផ្លេីមដំណេីរការvideo
          YoutubePlayer(
            controller: _controller,
            showVideoProgressIndicator: true,
            progressIndicatorColor: Colors.amber,
            ),
            SizedBox(height: 10,),
            Expanded(
              child:ListView.builder(
                itemCount: _videoIds.length,//រាប់ចំនួនvideo
                itemBuilder: (context, index){
                  return ListTile(
                    leading: const Icon(Icons.play_circle_outline),
                    title: Text(_titles[index],
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 16,
                      fontWeight: FontWeight.bold
                    ),
                    ),
                    //ចុចមេីលvideo
                    onTap: () => _playVideo(index),
                  );
                },
              )
               )
        ],
       ),
    );
  }
}
