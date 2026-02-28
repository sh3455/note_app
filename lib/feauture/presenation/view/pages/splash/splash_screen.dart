import 'package:flutter/material.dart';
import 'package:note_app/core/color/color_app.dart';
import 'package:note_app/feauture/presenation/view/pages/home/home_screen.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ElevatedButton(onPressed: (){
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) {
              return HomeScreen();
            },));
          }, child: Text("Button"))
        ],
      ),

    );
  }
}
