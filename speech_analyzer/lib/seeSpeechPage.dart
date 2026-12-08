import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'controllers/analysis_controller.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SeeSpeechPage extends StatelessWidget {
  const SeeSpeechPage({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AnalysisController>().state;

    ScreenUtil.init(
      context,
      designSize: const Size(1512, 982),
      minTextAdapt: true,
    );

    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(height: 60.h),
              Text(
                "See Speech",
                style: TextStyle(fontSize: 50.sp, color: Colors.white),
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
                  child: Text.rich(
                    style: TextStyle(color: Colors.white),
                    TextSpan(children: state.showcaseText),
                  ),
                  /**
                 * Text(
                  state.sourceText,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: Colors.white),
                  softWrap: true,
                  maxLines: 20,
                ) 
                */
                ),
              ),
              SizedBox(height: 20.h),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: Text("Back"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
