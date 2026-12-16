/// This file handles the text input page UI and button interactions


import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'analysis_page.dart';
import 'home_page.dart';
import '../controllers/analysis_controller.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TextInputPage extends StatefulWidget {
  const TextInputPage({super.key});

  @override
  State<TextInputPage> createState() => _TextInputPageState();
}

class _TextInputPageState extends State<TextInputPage> {
  final _textController = TextEditingController();
  bool  showSubmit = false; 

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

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
                "Text Input",
                style: TextStyle(fontSize: 50.sp, color: Colors.white),
              ),
              SizedBox(height: 40.h),
              SizedBox(
                height: 600.h,
                width: 1000.w,
                child: TextField( 
                  style: TextStyle(color: Colors.white),
                  maxLines: 20,
                  controller: _textController,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: 'Input your text here...',
                    hintStyle: TextStyle(color: Colors.white),
                  ),
                  onChanged: (value) => {
                    setState(() {
                      showSubmit = value.isNotEmpty;
                    })},
                ),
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
                  SizedBox(width: 30.w),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        disabledBackgroundColor: Colors.grey[100],
                        disabledForegroundColor: Colors.grey,
                      ),
                    onPressed: () {
                      _textController.clear();
                    },
                    child: Text("Clear"),
                  ),
                  SizedBox(width: 30.w),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        disabledBackgroundColor: Colors.grey[100],
                        disabledForegroundColor: Colors.grey,
                      ),
                    onPressed:   showSubmit ? (){
                      context.read<AnalysisController>().analyze(
                        _textController.text,
                      );
                      context.read<AnalysisController>().resetSelected();
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => AnalysisPage()),
                      );
                    } : null,
                    child: Text("Submit"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
