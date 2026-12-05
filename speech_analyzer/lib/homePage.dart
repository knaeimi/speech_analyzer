import 'package:flutter/material.dart';
import 'speech.dart';
import 'textInputPage.dart';

class HomePage extends StatelessWidget{
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Center (
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 40),
              Text(
                "Speech Analyzer",
                style: TextStyle(
                  fontSize: 40,
                  color: Colors.white
                )
              ),
              SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Speech())
                  );
                },
                child: Text(
                  'Speech Input Page',
                  style: TextStyle(
                    fontSize: 18 
                  )
                ),
              ),
              SizedBox(height: 20),
              Text(
                "Enable your device's microphone and give your speech. It can record up to 10 minutes and then analyze your speech.",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.white
                )
              ),
              SizedBox(height: 50),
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
                    fontSize: 18 
                  )
                ),
              ),
              SizedBox(height: 20),
              Text(
                "Copy or write your speech into the text box. Then submit to get your analysis.",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.white
                )
              ),
            ]
          ),
        )
      )
    );
  }
}