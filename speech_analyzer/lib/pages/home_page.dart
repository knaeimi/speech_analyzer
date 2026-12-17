/// This file handles the UI of the home page

import 'package:flutter/material.dart';
import 'speech_input_page.dart';
import 'text_input_page.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomePage extends StatelessWidget{
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
     ScreenUtil.init(
      context,
      designSize: const Size(1512, 982),
      minTextAdapt: true,
    );

    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(20.r),
        child: Center (
          child:SingleChildScrollView( //from stackoverflow -- fixes the pixel overflow by making the page scrollable when stuff is cut off
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 60.h),
              Text(
                "Speech Analyzer",
                style: TextStyle(
                  fontSize: 50.sp,
                  color: Colors.white
                )
              ),
              SizedBox(height: 30.h),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => SpeechInputPage())
                  );
                },
                child: Text(
                  'Speech Input Page',
                  style: TextStyle(
                    fontSize: 18.sp
                  )
                ),
              ),
              SizedBox(height: 20.h),
              Text(
                "Enable your device's microphone and give your speech. It can record up to 10 minutes and then analyze your speech.",
                style: TextStyle(
                  fontSize: 18.sp,
                  color: Colors.white
                )
              ),
              SizedBox(height: 50.h),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => TextInputPage())
                  );
                },
                child: Text(
                  'Text Input Page',
                  style: TextStyle(
                    fontSize: 18.sp 
                  )
                ),
              ),
              SizedBox(height: 20.h),
              Text(
                "Copy or write your speech into the text box. Then submit to get your analysis.",
                style: TextStyle(
                  fontSize: 18.sp,
                  color: Colors.white
                )
              ),
            ]
          ),
        )
      )
    ));
  }
}