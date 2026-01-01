import 'dart:async';

import 'package:flutter/material.dart';
import 'package:news_app/core/resources/app_image.dart';
import 'package:news_app/feature/home/view.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    Timer(Duration(seconds: 5), (){
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> HomeScreen()));
    });
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 8, 40, 87),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Stack(
            children: [
               Image.asset(AppImage.frame2 , width: 200),
               Padding(
                 padding: const EdgeInsets.only(top: 70, left: 170),
                 child: Image.asset(AppImage.frame1, width: 235,height: 60,),
               ),
            ],
          ),
        ],
      )
      //another solution
      // Column(
      //   mainAxisAlignment: MainAxisAlignment.center,
      //   crossAxisAlignment: CrossAxisAlignment.center,
      //   children: [
      //     Row(
      //       mainAxisAlignment: MainAxisAlignment.center,
      //       children: [
      //         Image.asset(AppImage.frame2 , width: 166),
      //         Padding(
      //           padding: const EdgeInsets.only(bottom: 50),
      //           child: Image.asset(AppImage.frame1, width: 235,height: 60,),
      //         ),
      //       ],
      //     )
      //   ],
      // )
    );
  }
}