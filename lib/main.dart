import 'package:flutter/material.dart';
import 'views/HomeScreen/home_screen.dart';
import 'package:get/get.dart';
import '../../controller/Router.dart';
void main()=> runApp(Home());
class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      theme: ThemeData(
    fontFamily: 'Battambang',
    primarySwatch: Colors.blue,
   ),
      debugShowCheckedModeBanner: false,
      home: APP(),
      initialRoute: '/HomeScreen',
      getPages: getroute(),
    );
  }
}

