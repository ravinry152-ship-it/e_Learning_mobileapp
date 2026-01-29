import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:learn_app/views/Subject/technology/flutter.dart';
import 'package:learn_app/views/Subject/technology/python.dart';
class Cs extends StatelessWidget {
  const Cs({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(80),
        child: AppBar(
          title: Text(
            "រៀន IT និង CS",
            style: TextStyle(
              color: Colors.black,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          backgroundColor: Colors.blue,
          centerTitle: true,
        ),
      ),
      body: Column(
        children: [
          SizedBox(height: 30),

          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: GridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: 20,
                crossAxisSpacing: 20,
                childAspectRatio: 0.8,

                children: [
                  InkWell(
                    onTap: () {
                     Get.to(Flutter());
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        image: DecorationImage(
                          image: AssetImage('assets/images/9.png'),
                          fit: BoxFit.cover,
                        ),
                      ),
                      padding: EdgeInsets.only(top: 170, left: 50),
                      child: Text("Flutter",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                      ),
                    ),
                  ),
                   InkWell(
                    onTap: () => {
                      print("Cs2"),
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        image: DecorationImage(
                          image: AssetImage("assets/images/10.png"),
                          fit: BoxFit.cover,
                          )
                      ),
                    ),
                   ),
                   InkWell(
                    onTap: () => {
                      print("Cs3"),
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        image: DecorationImage(image: AssetImage('assets/images/11.png'),
                        fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    ),
                    InkWell(
                      onTap: () =>{
                        print("Cs4"),
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          image: DecorationImage(image: AssetImage('assets/images/12.png'),
                          fit: BoxFit.cover,)
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () => {
                        Get.to(Python())
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          image: DecorationImage(image: AssetImage("assets/images/5.png"),
                          fit: BoxFit.cover,)
                        ),
                        padding: EdgeInsets.only(top: 170 ,left: 40),
                        child: Text("Python Programming",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),),
                      ),
                    ),
                    InkWell(
                      onTap: () => {
                        print("Cs6")
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          image: DecorationImage(image: AssetImage('assets/images/6.png'),
                          fit: BoxFit.cover,
                          )
                        ),
                      ),
                    )
                 
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
