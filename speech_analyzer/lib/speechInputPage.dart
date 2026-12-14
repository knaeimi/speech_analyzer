import 'dart:async';
import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_recognition_result.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:speech_to_text/speech_to_text.dart';
import 'analysisPage.dart';
import 'homePage.dart';
import 'controllers/analysis_controller.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

// Class Created for the initialization of speech library
class Speech extends StatefulWidget {
  const Speech({super.key});

  @override
  State<Speech> createState() => _SpeechState();
}

// Class where speech library is initialized
class _SpeechState extends State<Speech> {
  bool isAvailable = false;
  var micPermission;
  var stat;
  SpeechToText _speechToText = SpeechToText();
  bool _speechEnabled = false;
  String _currentWords = '';
  String _transcribedWords = '';
  double _pluginConfidenceScore = 1.0;
  int _clearOffset = 0;

  @override
  void initState() {
    super.initState();
    _initSpeech();
  }

  void _initSpeech() async {
    _speechEnabled = await _speechToText.initialize();
    setState(() {});

    // maybe remove?
    micPermission = await Permission.microphone.request();
    stat = await Permission.microphone.status;
  }

  void _startListening() async {

    await _speechToText.listen(
      onResult: _onSpeechResult,
      listenOptions: SpeechListenOptions(
        listenMode: ListenMode.dictation,
        cancelOnError: false,
        partialResults: true,
        autoPunctuation: true,
        contextualPhrases: List.of(["um","umm","ummm","ummmm","ummmmmm","uh","like","huh",]),
        listenFor: Duration(
          minutes: 10,
        ), // make sure this works as I want it to (will the web automatically time it out)
      ),
    );
    setState(() {
      _speechEnabled = true;
    });
  }

  // TODO: speechToText does not stop listening when you click stop
  Future _stopListening() async {
    setState(() {
      _speechEnabled = false;
    });
    await _speechToText.stop();
  }

  void _onSpeechResult(SpeechRecognitionResult result) {
    _transcribedWords = result.recognizedWords;

    setState(() {
      //every time user presses clear we index further into the string and chop off the old words.

      _currentWords = _transcribedWords.substring(_clearOffset).trim(); // if user hasn't pressed clear the offset is 0 so we get the full string

      if (result.hasConfidenceRating && result.confidence > 0) {
        _pluginConfidenceScore = result.confidence;
      }
    });
  }

  void _statusListener(String status) async {
    if (status == "done" && _speechEnabled) {
      setState(() {
        _currentWords = "";
        _speechEnabled = false;
      });
    }
    _startListening();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _speechToText.cancel();
  }

  // Change, edit, refactor if necessary
  // Speech Input page UI
  @override
  Widget build(BuildContext context) {
    ScreenUtil.init(
      context,
      designSize: const Size(1512, 982),
      minTextAdapt: true,
    );

    return Center(
      child: Scaffold(
        body: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(height: 60.h),
              Text(
                "Speech Input",
                style: TextStyle(fontSize: 50.sp, color: Colors.white),
              ),
              SizedBox(height: 30.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pop(
                        context,
                        MaterialPageRoute(builder: (context) => HomePage()),
                      );
                    },
                    child: Icon(Icons.home),
                  ),
                  SizedBox(width: 20.w),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        // if we don't use setState here it doesn't clear until you start speaking again
                        _currentWords = ''; //textbox is empty now until you start speaking again
                        _clearOffset = _transcribedWords.toString().length; //listener remembers every word, so just record current string length as an 'offset' and then go that many characters in for substring
                      });
                    },
                    child: Text("Clear"),
                  ),
                  SizedBox(width: 20.w),
                  ElevatedButton(
                     style: ElevatedButton.styleFrom(
                        disabledBackgroundColor: Colors.grey[100],
                        disabledForegroundColor: Colors.grey,
                      ),
                      
                    onPressed: _currentWords.isNotEmpty ? () { 
                      _currentWords = _currentWords.toLowerCase();
                      context.read<AnalysisController>().analyze(_currentWords);
                      print(_pluginConfidenceScore);
                      _speechToText.stop();

                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => AnalysisPage()),
                      );
                    } : null,
                    child: Text("Submit"),
                  ),
                  SizedBox(width: 20.w),
                ],
              ),
              SizedBox(height: 30.h),
              FloatingActionButton(
                onPressed: //TODO: Add guards inside _startListening and __stopListening
                _speechToText.isNotListening ? _startListening: _stopListening,
                tooltip: 'Listen',
                child: Icon(_speechToText.isNotListening ? Icons.mic_off : Icons.mic),
              ),
              SizedBox(height: 30.h),
              Container(
                width: 1000.w,
                height: 600.h,
                padding: EdgeInsetsGeometry.fromLTRB(10.w, 10.h, 10.w, 10.h),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.white),
                ),
                child: SingleChildScrollView(
                  child: Text(
                    _currentWords,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: Colors.white),
                    softWrap: true,
                    maxLines: 20,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
