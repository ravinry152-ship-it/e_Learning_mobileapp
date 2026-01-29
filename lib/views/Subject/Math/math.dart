
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:learn_app/views/Subject/Math/Mathvideo/A.dart';
import 'package:learn_app/views/Subject/Math/Mathvideo/B.dart';
import 'package:learn_app/views/Subject/Math/Mathvideo/C.dart';
import 'package:learn_app/views/Subject/Math/Mathvideo/D.dart';
import 'package:learn_app/views/Subject/Math/Mathvideo/E.dart';
import 'package:learn_app/views/Subject/Math/Mathvideo/F.dart';
import 'package:learn_app/views/Subject/Math/Mathvideo/G.dart';
class Math extends StatelessWidget {
  const Math({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(80),
        child: AppBar(
          title: Text(
            "រៀនគណិតវិទ្យា",
            style: TextStyle(
              color: Colors.black,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          backgroundColor: Colors.blue,
          centerTitle: true,
        ),
      ),

      body: Column(
        children: [
          SizedBox(height: 20),

          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20), 
              child: GridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: 20,
                crossAxisSpacing: 25,
                childAspectRatio: 0.8,

                children: [
              
            InkWell(
           onTap: () {
         Get.to(() => const Math1());
       },
  borderRadius: BorderRadius.circular(12),
  child: Container(
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: Colors.blue.shade100, width: 2),
      boxShadow: [
        BoxShadow(
          color: Colors.grey.withOpacity(0.1),
          blurRadius: 6,
          spreadRadius: 2,
        ),
      ],
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Icon Circle
        Container(
          width: 70,
          height: 70,
          decoration: BoxDecoration(
            color: Colors.blue.shade50,
            shape: BoxShape.circle,
            border: Border.all(color: Colors.blue.shade200, width: 2),
          ),
          child: Center(
            child: Icon(
              Icons.calculate,
              size: 36,
              color: Colors.blue.shade700,
            ),
          ),
        ),
        
        const SizedBox(height: 15),
        
        // Lesson Number
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.blue.shade100,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            'មេរៀនទី១',
            style: TextStyle(
              color: Colors.blue.shade800,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        
        const SizedBox(height: 10),
        
        // Title
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Text(
            'ចំនួនកុំផ្លិច',
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.black,
              fontSize: 18,
              fontWeight: FontWeight.bold,
              height: 1.3,
            ),
          ),
        ),
        const SizedBox(height: 8),
             ],
             ),
              ),
                ) ,
                  InkWell(
                    onTap: () => {
                      Get.to(Math2())
                    },
                     child:  Container(
                    decoration: BoxDecoration(
                      color:  Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                     BoxShadow(
                       color: Colors.grey.withOpacity(0.1),
                       blurRadius: 6,
                        spreadRadius: 2,
                    ),
                    ],
                    ),
                    width: 200,
                    height: 200,
                   // padding: EdgeInsets.only(top: 50 ,left: 20),
                    child:Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: 70,
                          height: 70,
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.blue.shade50,
                                 shape: BoxShape.circle,
                               border: Border.all(color: Colors.blue.shade200, width: 2),
                            ),
                            child: Icon(
                              Icons.timeline,
                              size: 36,
                              color: Colors.deepOrange.shade700,
                            ),
                            
                          ),
                        ),
                        SizedBox(height: 15,),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                          decoration: BoxDecoration(
                          color: Colors.blue.shade100,
                          borderRadius: BorderRadius.circular(20),
                         ),
                         child: Text(
                          'មេរៀនទី២',
                          style: TextStyle(
                            color: Colors.black87,
                            fontSize: 14,
                            fontWeight: FontWeight.bold
                          ),
                         ),
                        ),
                        SizedBox(height: 15,),
                        Text(
                          'លីមីតនៃអនុគមន៏',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            height: 1.3
                          ),
                        )
                      ],
                    ),
                  ),
                   ),

                   InkWell(
                    onTap: () => {
                      Get.to(Math3())
                    },
                    child: Column(
                      children: [
                        Container(
                        decoration: BoxDecoration(
                          color:  Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        width: 200,
                        height: 200,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // ignore: sized_box_for_whitespace
                            Container(
                              width: 70,
                              height: 70,
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.blue.shade50,
                                  shape: BoxShape.circle,
                                  border: Border.all(color: Colors.blue.shade200, width: 2),
                                ),
                                child: Icon(Icons.trending_up,color: Colors.purple,),
                              ),
                            ),
                            SizedBox(height: 15,),
                             Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                          decoration: BoxDecoration(
                          color: Colors.blue.shade100,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          'មេរៀនទី៣',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 14,
                            fontWeight: FontWeight.bold
                          ),
                        ),
                        ),
                        SizedBox(height: 15,),
                        Text(
                          'អាំងតេក្រាល',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            height: 1.3
                          )),
                        
                          ],
                        ),
                        ),
                      ],
                    ),
                  ),
                   
                   InkWell(
                    onTap: () => {
                      Get.to(Math4())
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color:  Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      width: 200,
                      height: 200,
                     child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // ignore: sized_box_for_whitespace
                        Container(
                          width: 70,
                          height: 70,
                          child: Container(
                            decoration: BoxDecoration(
                               color: Colors.blue.shade50,
                                  shape: BoxShape.circle,
                                  border: Border.all(color: Colors.blue.shade200, width: 2),
                            ),
                            child: Icon(Icons.calculate,color:Colors.red.shade700,size: 36,)
                          ),
                        ),
                        SizedBox(height: 15,),
                        Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                        decoration: BoxDecoration(
                        color: Colors.blue.shade100,
                        borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          'មេរៀនទី៤',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        ),
                        SizedBox(height: 15,),
                        Text(
                          'សមឺការឌីផេរ៉ង់ស្យែល',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                            height: 1.3
                          ),
                        )
                      ],
                     ),
                    ),
                   ),
                   InkWell(
                    onTap: () => {
                      Get.to(Math5())
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      width: 200,
                      height: 200,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // ignore: sized_box_for_whitespace
                          Container(
                            width: 70,
                            height: 70,
                            child: Container(
                              decoration: BoxDecoration(
                                  color: Colors.blue.shade50,
                                  shape: BoxShape.circle,
                                  border: Border.all(color: Colors.blue.shade200, width: 2),
                              ),
                              child: Icon(Icons.trending_up,color: Colors.yellow.shade700,size: 36,),
                            ),
                          ),
                          SizedBox(height: 15,),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                            decoration: BoxDecoration(
                             color: Colors.blue.shade100,
                             borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              'មេរៀនទី៥',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 14,
                                fontWeight: FontWeight.bold
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 15,
                          ),
                          Text(
                            'កោនិក',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              height: 1.3
                            ),
                          )
                        ],
                      ),
                    ),
                   ),
                   InkWell(
                    onTap: () => {
                      Get.to(Math6())
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                    ),
                    width: 200,
                    height: 200,
                   child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // ignore: sized_box_for_whitespace
                      Container(
                        width: 70,
                        height: 70,
                        child: Container(
                        decoration: BoxDecoration(
                            color: Colors.blue.shade50,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.blue.shade200, width: 2),
                        ),
                        child: Icon(Icons.bar_chart, color: Colors.green.shade700, size: 32,),
                      ),
                      ),
                      SizedBox(
                        height: 15,
                      ),
                      Container(
                       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(
                      color: Colors.blue.shade100,
                      borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          'មេរៀនទី៦',
                          style: TextStyle(
                            color: Colors.black54,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      SizedBox(height: 15,),
                      Text(
                        'ប្រូបាប',
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          height: 1.3
                        ),
                      )
                    ],
                   ),
                   ),
                   ),
                    InkWell(
                      onTap: () => {
                        Get.to(Math7())
                      },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                    ),
                    width: 200,
                    height: 200,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // ignore: sized_box_for_whitespace
                        Container(
                          width: 70,
                          height: 70,
                              child:  Container(
                             decoration: BoxDecoration(
                            color: Colors.blue.shade50,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.blue.shade200, width: 2),
                        ),
                        child: Icon(Icons.calculate , color: Colors.lime, size: 32,),
                        ),
                        ),
                        
                        SizedBox(height: 15,),
                        Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(
                      color: Colors.blue.shade100,
                      borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          'មេរៀនទី៧',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        ),
                        SizedBox(height: 15,),
                        Text(
                          'អនុគមន៏ត្រៀមបាក់ឌុប',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 18,
                            fontWeight: FontWeight.bold
                          ),
                        )
                      ],
                    ),
                   ),
                   ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
