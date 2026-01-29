import 'package:flutter/material.dart';
import 'package:learn_app/views/Subject/Math/math.dart';
import 'package:learn_app/views/Subject/Math/math_video.dart';
import 'package:learn_app/views/Subject/technology/AI%20%20or%20ML.dart';
import 'package:learn_app/views/Subject/technology/backend.dart';
import 'package:learn_app/views/Subject/technology/cs.dart';
import 'package:learn_app/views/Subject/technology/python.dart';
import 'drawer.dart';
import 'unitnew.dart';
import 'package:get/get.dart';
class APP extends StatelessWidget {
  const APP({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        drawer: Drawer(
          //call  class HomeDrawer
         child:  HomeDrawer()
        ),
        backgroundColor: Color(0xFFE5E5E5),
      appBar: AppBar(
        title: Text(
          "Khmer-Learning",
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.blue,
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: CircleAvatar(
              radius: 20,
              backgroundImage: NetworkImage(
                "https://img.freepik.com/free-vector/smiling-young-man-illustration_1308-174669.jpg",
              ),
              backgroundColor: Colors.white,
            ),
          )
        ],
      ),

      body: Container(
        padding: EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            SizedBox(height: 10),

            // Search box
            TextField(
              decoration: InputDecoration(
                hintText: "ស្វែងរក",
                filled: true,
                prefixIcon: Icon(Icons.search),
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),

            SizedBox(height: 30),

            // Row Menu
            Row(
              children: [
                InkWell(
                  onTap: () {
                   Get.toNamed('/Math');
                  },
                  borderRadius: BorderRadius.circular(10),
                  child: Column(
                    children: [
                      Container(
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          image: DecorationImage(
                            image: AssetImage('assets/images/1.png'),
                            fit: BoxFit.cover,
                          ),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        width: 60,
                        height: 60,
                      ),

                      SizedBox(height: 5),

                      Text(
                        "គណិតវិទ្យា",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 30,),
                Column(
                    children: [
                        InkWell(
                            onTap: () => {
                               Get.toNamed('/English')
                            },
                            borderRadius: BorderRadius.circular(10),
                            child: Column(
                                children: [
                                    Container(
                                        decoration: BoxDecoration(
                                            color: Colors.grey,
                                            image: DecorationImage(
                                                image:AssetImage('assets/images/2.png'),
                                                fit: BoxFit.cover
                                                 ),
                                                 borderRadius: BorderRadius.circular(10)
                                        ),
                                        width: 60,
                                        height: 60,
                                    ),
                                    SizedBox(height: 5,),
                                    Text(
                                        "ភាសាអង់គ្លេស",
                                        style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.bold
                                        ),
                                    )
                                ],
                            ),
                        ),
                    ],
                ),
                SizedBox(width:30,),
                Column(
                    children: [
                        InkWell(
                            onTap: () =>{
                               Get.toNamed('/Cs')
                            } ,
                            child: Column(
                                children: [
                                    Container(
                                        decoration: BoxDecoration(
                                            color: Colors.grey,
                                            image: DecorationImage(
                                                image:AssetImage("assets/images/3.png"),
                                                fit: BoxFit.cover
                                                ),
                                                borderRadius: BorderRadius.circular(10)
                                        ),
                                        width: 60,
                                        height: 60,
                                    ),
                                    SizedBox(height: 5,),
                                    Text(
                                        "រៀនCs",
                                        style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.bold
                                        ),
                                    )
                                ],
                            ),
                        )
                    ],
                ),
                SizedBox(width: 20,),
                Column(
                    children: [
                        InkWell(
                            onTap: () => {
                                print("Test")
                            },
                            child: Column(
                                children: [
                                    Container(
                                        decoration: BoxDecoration(
                                            color: Colors.grey[300],
                                            image: DecorationImage(
                                                image: AssetImage('assets/images/4.png'),
                                                fit: BoxFit.cover

                                                 ),
                                        ),
                                        width: 60,
                                        height: 60,
                                    ),
                                    SizedBox(height: 5,),
                                    Text(
                                        "សាកល្បងប្រឡង",
                                        style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.bold
                                        ),
                                    ), 
                                ],
                            ),
                        ),                        
                    ],
                )
              ],
            ),
            SizedBox(height: 20,),
           Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  children: [
    InkWell(
      onTap: () {
        print("មេរៀនពេញនិយម Clicked");
      },
      child: Container(
        padding: EdgeInsets.all(5),
        child: Text(
          "មេរៀនពេញនិយម",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFF0D5EA6),
          ),
        ),
      ),
    ),

    // Arrow on the right
    InkWell(
      onTap: () {
        Get.to(Math());
      },
      child: Icon(
        Icons.arrow_forward,
        color: Color(0xFF0D5EA6),
      ),
    ),
  ],
),
SizedBox(height: 20,),
//============ប្រេីសម្រាប់Scroll=================
SingleChildScrollView(
scrollDirection: Axis.horizontal,
child: Row(
    children: [
        Stack(
          children: [
           InkWell(
            onTap: () => {
               Get.to(Python())
            },
            child:  Container(
            decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(10),
                image: DecorationImage(
                  image: AssetImage('assets/images/5.png'),
                  fit: BoxFit.cover,
                   ),
            ),
            width: 250,
            height: 160,
            padding: EdgeInsets.only(top: 135, left: 50),
            child: Text("python programing",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
            ),
        ),
           ),
         Positioned.fill(
      child: Align(
        alignment: Alignment.center,
        child: Container(
          padding: EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.black54,
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.play_arrow,
            color: Colors.white,
            size: 40,
          ),
        ),
      ),
    ),
          ],
        ),
        SizedBox(width: 15,),
       Stack(
          children: [
            InkWell(
            onTap: () => {
             Get.to(AIOrML())
            },
            child:  Container(
          decoration: BoxDecoration(
            color: Colors.red,
            borderRadius: BorderRadius.circular(10),
            image: DecorationImage(
              image:AssetImage("assets/images/6.png"),
              fit: BoxFit.cover,
              )
          ),
          width: 250,
          height: 160,
        ),
            ),
        Positioned.fill(
      child: Align(
        alignment: Alignment.center,
        child: Container(
          padding: EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.black54,
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.play_arrow,
            color: Colors.white,
            size: 40,
          ),
        ),
      ),
    ),

          ],
       ),
        SizedBox(width: 15,),
       Stack(
         children: [
          InkWell(
            onTap: () => {
              Get.to(MathVideo())
            },
            child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            image: DecorationImage(
              image:AssetImage('assets/images/7.png'),
              fit: BoxFit.cover
               ),
            color: Colors.red,
          ),
          width:250 ,
          height: 160,
        ),
          ),
         Positioned.fill(
      child: Align(
        alignment: Alignment.center,
        child: Container(
          padding: EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.black54,
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.play_arrow,
            color: Colors.white,
            size: 40,
          ),
        ),
      ),
    ),
         ],
       ),
        SizedBox(width: 15,),
        Stack(
  children: [
    InkWell(
      onTap: () => {
        Get.to(Backend())
      },
   
   child:  Container(
      width: 250,
      height: 160,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        image: DecorationImage(
          image: AssetImage('assets/images/8.png'),
        fit: BoxFit.cover
      ),
    ),
    ),
     ),
    // Video Icon at center
    Positioned.fill(
      child: Align(
        alignment: Alignment.center,
        child: Container(
          padding: EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.black54,
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.play_arrow,
            color: Colors.white,
            size: 40,
          ),
        ),
      ),
    ),
  ],
)

    ],
),
),
SizedBox(height: 10,),
Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
   children: [
    InkWell(
      onTap: () {
        print("មេរៀនពេញនិយម Clicked");
      },
      child: Container(
        padding: EdgeInsets.all(5),
        child: Text(
          "មេរៀនថ្មីៗ",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.blueAccent,
          ),
        ),
      ),
    ),

    // Arrow on the right
    InkWell(
      onTap: () {
       Get.to(Cs());
      },
      child: Icon(
        Icons.arrow_forward,
        color: Color.fromARGB(255, 13, 46, 166),
      ),
    ),
  ],
),
//SizedBox(height: 10,),
Container(
  padding: EdgeInsets.all(10),
  child: New(),
),
/*SizedBox(height: 5,),
Container(
  padding: EdgeInsets.all(2),
  child: Buttom()
)*/

  ],
        ),
      )
    );
  }
}
