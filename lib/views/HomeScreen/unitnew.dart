import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:learn_app/views/Subject/technology/flutter.dart';
import 'package:learn_app/views/Subject/technology/linux.dart';
class New extends StatelessWidget {
  const New({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),

      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,

        child: Row(
          children: [
            InkWell(
              onTap: () {
               Get.to(Flutter());
              },
              child: Container(
                width: 160,
                height: 120,
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(10),
                  image: DecorationImage(
                    image:AssetImage('assets/images/9.png'),
                    fit: BoxFit.cover
                    )
                ),
              ),
            ),

            SizedBox(width: 15),

            InkWell(
              onTap: () {
                Get.to(Linux());
              },
              child: Container(
                width: 160,
                height: 120,
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(10),
                  image: DecorationImage(
                    image:AssetImage('assets/images/10.png'),
                    fit: BoxFit.cover
                    )
                ),
              ),
            ),

            SizedBox(width: 15),

            InkWell(
              onTap: () {
                print("Item 3");
              },
              child: Container(
                width: 160,
                height: 120,
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(10),
                  image: DecorationImage(
                    image: AssetImage('assets/images/11.png'),
                    fit: BoxFit.cover
                  )
                ),
              ),
            ),
            SizedBox(width: 15,),
            InkWell(
              onTap: () => {
                print("KKKK")

              },
              child: Container(
                width: 160,
                height: 120,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.purple,
                  image: DecorationImage(
                    image: AssetImage('assets/images/12.png'),
                    fit: BoxFit.cover
                    )
                ),
              ),
              
            )
          ],
        ),
      ),
    );
  }
}
