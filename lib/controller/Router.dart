// ignore: file_names
import 'package:get/get.dart';
import 'package:learn_app/views/Subject/English/english.dart';
import 'package:learn_app/views/Subject/Math/math.dart';
import '../views/HomeScreen/home_screen.dart';
import '../views/Subject/technology/cs.dart';

List<GetPage<dynamic>> getroute() {
  return [
    GetPage(
      name: '/HomeScreen',
      page: () => APP(),
    ),
    GetPage(
      name: '/Cs',
      page: () => Cs(),
    ),
    GetPage(
      name: '/English', page: () => English()
      ),
    GetPage(
      name: '/Math', page: () => Math()
      ),
   // GetPage(
      //name: '/test', page:()=> test )    
  ];
}
