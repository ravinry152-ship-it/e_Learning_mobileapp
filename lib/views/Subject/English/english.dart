import 'package:flutter/material.dart';
class English extends StatelessWidget {
  const English({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(80),
         child:AppBar(
            title: Text("Learn English",
            style: TextStyle(
              color: Colors.black,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
            ),
            backgroundColor: Colors.blue,
            centerTitle: true,
         ) ,
         ),
         body: Column(
          children: [
            SizedBox(height: 20,),
            Expanded(
              child:Padding(padding: EdgeInsets.symmetric(horizontal: 20),
              child: GridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: 25,
                crossAxisSpacing: 25,
                childAspectRatio: 0.70,
                children: [
                  InkWell(
                    onTap: () => {
                      print("English1"),
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.green,
                        borderRadius: BorderRadius.circular(10),
                        image: DecorationImage(image: AssetImage('assets/images/19.png'),
                        fit: BoxFit.cover
                        ),
                      ),
                    ),

                  ),
                  InkWell(
                    onTap: () => {
                      print('English2'),
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.green,
                        borderRadius: BorderRadius.circular(10),
                        image: DecorationImage(image: AssetImage('assets/images/20.png'),
                        fit: BoxFit.cover
                        )
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () => {
                      print("Eng3"),
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.green,
                        borderRadius: BorderRadius.circular(10),
                        image: DecorationImage(image: AssetImage('assets/images/21.png'),
                        fit: BoxFit.cover
                      ),
                    ),
                  ),
                  ),
                  InkWell(
                    onTap: () => {
                      print("Eng4"),
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.green,
                        borderRadius: BorderRadius.circular(10),
                        image: DecorationImage(image: AssetImage('assets/images/22.png'),
                        fit: BoxFit.cover
                      ),
                    ),
                  ),
                  )
                ],
                )
              ),
         ),
          ],
         ),
    );
  }
}