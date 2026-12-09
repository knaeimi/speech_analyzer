import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'controllers/analysis_controller.dart';
import 'seeSpeechPage.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/**
 * Analysis page class
 */
class AnalysisPage extends StatelessWidget{
  const AnalysisPage({super.key});
  @override
  Widget build(BuildContext context) {
    final state = context.watch<AnalysisController>().state;
    List colors = [Colors.transparent, Colors.green,Colors.blue,Colors.red,Colors.yellow,Colors.purple];
    bool showReset = context.read<AnalysisController>().getModified();
    bool showShort = context.read<AnalysisController>().getShortWords();
    bool showSelect = context.read<AnalysisController>().getSelected();
    bool showHighlight = context.read<AnalysisController>().getHighlighted();

    ScreenUtil.init(
      context,
      designSize: const Size(1512, 982),
      minTextAdapt: true,
    );

    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(20.r),
        child: Stack( 
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children:[
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        disabledBackgroundColor: Colors.grey[100],
                        disabledForegroundColor: Colors.grey,
                      ),
                      onPressed: showReset ? () {
                        context.read<AnalysisController>().resetSelected();
                        context.read<AnalysisController>().sortByCount();
                      } : null,
                      child: Text("Reset List"),
                    ),
                    SizedBox(height: 10.h),
                    if (context.read<AnalysisController>().getSortMethod()!=0) 
                      Padding(
                        padding: EdgeInsets.all(10.r),
                        child: ElevatedButton(
                          onPressed: () {
                            context.read<AnalysisController>().sortByCount();
                          },
                          child: Text('Sort By Word Count'),
                        ),
                      ),
                    if (context.read<AnalysisController>().getSortMethod()!=1) 
                      Padding(
                        padding: EdgeInsets.all(10.r),
                        child: ElevatedButton(
                          onPressed: () {
                            context.read<AnalysisController>().alphabatize();
                          },
                          child: Text("Alphabatize List"),
                        ),
                      ),
                    if (context.read<AnalysisController>().getSortMethod()!=2)
                      Padding(
                        padding: EdgeInsets.all(10.r),
                        child: ElevatedButton(
                          onPressed: () {
                            context.read<AnalysisController>().sortByLengthBig();
                          },
                          child: Text("Sort by Word Length (big to small)"),
                        ),
                      ),
                    if (context.read<AnalysisController>().getSortMethod()!=3)
                      Padding(
                        padding: EdgeInsets.all(10.r),
                        child: ElevatedButton(
                          onPressed: () {
                            context.read<AnalysisController>().sortByLengthSnall();
                          },
                          child: Text("Sort by Word Length (small to big)"),
                        ),
                      ),
                    SizedBox(height: 10.h),
                    ElevatedButton(
                      onPressed: () {
                        final average = context
                          .read<AnalysisController>()
                          .averageSentenceLength();
                        final message = average == 0
                          ? 'You need to include a period to return a sentence length.'
                          : 'Your average sentence length is ${average.toStringAsFixed(2)} words per sentence.';
                        final wordCount = context
                          .read<AnalysisController>()
                          .totalWordCount();
                        final wordMessage = 'Your total word count is ${wordCount.toStringAsFixed(0)} words.';
                        showDialog<void>(
                          context: context,
                          builder: (context) => AlertDialog(content: Text('$message\n$wordMessage')),
                        );
                      },
                      child: Text("Length Analysis"),
                    ),
                    SizedBox(height: 20.h),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        disabledBackgroundColor: Colors.grey[100],
                        disabledForegroundColor: Colors.grey,
                      ),
                      onPressed: !showShort ? () => context.read<AnalysisController>().removeShortWords() : null, 
                      child: Text("Remove Short Words")
                    ),
                    SizedBox(height: 20.h),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        disabledBackgroundColor: Colors.grey[100],
                        disabledForegroundColor: Colors.grey,
                      ),
                      onPressed: showSelect ? () =>
                        context.read<AnalysisController>().removeSelected() : null,
                      child: Text("Remove Selected"),
                    ),
                    SizedBox(height: 20.h),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        disabledBackgroundColor: Colors.grey[100],
                        disabledForegroundColor: Colors.grey,
                      ),
                      onPressed: showHighlight ? () {
                          context.read<AnalysisController>().highlights();
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => SeeSpeechPage()),
                          );
                      } : null,
                      child: Text("Show Highlighted Text"),
                    ),
                  SizedBox(height: 20.h),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.lightBlue[100],
                      foregroundColor: Colors.lightBlue[900]
                    ),
                    onPressed: () {
                      final resetMessage = 'Reset list: Returns any removed words and clears any highlighted words.';
                      final sortByMessage = 'Sort by: You can choose to sort the list by word frequency, word length, or alphabetically.';
                      final lengthMessage = 'Length Analysis: Shows your average sentence length and total word count.';
                      final removeShortMessage = 'Remove Short Words: Removes all words with three or fewer letters from the visible list. Use reset list to return them.';
                      final removeSelectedMessage = 'Remove Selected: Any words with a check in the second column will be removed from the visible list. Use reset list to return them.';
                      final highlightMessage = 'Show Highlighted Text: Takes you to a page with your original input, with every word you selected in the first column highlighted in the color you chose.';
                      showDialog<void>(
                        context: context,
                        builder: (context) => AlertDialog(content: Text(
                          "$resetMessage\n$sortByMessage\n$lengthMessage\n$removeShortMessage\n$removeSelectedMessage\n$highlightMessage",
                          textAlign: TextAlign.center,
                        )),
                      );
                    },
                    child: Text("Analysis Exaplanation"),
                  ),
                  SizedBox(height: 20.h),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.lightBlue[100],
                      foregroundColor: Colors.lightBlue[900]
                    ),
                    onPressed: () {
                      context.read<AnalysisController>().resetSelected();
                      context.read<AnalysisController>().sortByCount();
                      Navigator.pop(context);
                    },
                    child: Text("Back"),
                  ),
                ]
              )),
            ),
            Align(
              alignment: Alignment.center,
              child: SingleChildScrollView(
                child:Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    "Analysis",
                    style: TextStyle(
                      fontSize: 50.sp,
                      color: Colors.white
                    )
                  ),
                  SizedBox(height: 20.h),
                  SizedBox(
                    height: 740.h,
                    child: SingleChildScrollView(
                      scrollDirection: Axis.vertical,
                      child: DataTable(
                        dataTextStyle: TextStyle(color: Colors.white),
                        columnSpacing: 50.w,
                        columns: const <DataColumn>[
                          DataColumn(
                            label: Text(
                              'Highlight',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          DataColumn(
                            label: Text(
                              'Select',
                              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
                            ),
                          ),
                          DataColumn(
                            label: Text(
                              'Word',
                              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
                            ),
                          ),
                          DataColumn(
                            label: Text(
                              'Times used',
                              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
                            ),
                            headingRowAlignment: MainAxisAlignment.center
                          ),
                        ],
                        rows: [
                          for(final entry in state.displayedWords)
                            DataRow(
                              key: ValueKey(entry.word),
                              cells: [
                                DataCell(
                                  Checkbox(
                                    value: state.highlightedWords.containsKey(entry.word),
                                    activeColor: colors[state.highlightedWords[entry.word] ?? 0], //index into colors at the index stored in the highlightedWords map, else index in at 0 which is transparent
                                    checkColor: colors[state.highlightedWords[entry.word] ?? 0], //same color as activeColor so the box is one color
                                    onChanged: (value) => context
                                      .read<AnalysisController>()
                                      .setWordHighlighted(entry.word, colors.length), //pass length of colors to use for indexing logic in analysis
                                  ),
                                ),
                                DataCell(
                                  Checkbox(
                                    value: state.selectedWords.contains(entry.word),
                                    onChanged: (value) => context
                                        .read<AnalysisController>()
                                        .setWordSelected(entry.word, value ?? false),
                                  ),
                                ),
                                DataCell(Text(entry.word)),
                                DataCell(Text(entry.count.toString())),
                              ],
                            ),
                        ],
                      ),
                    ),
                  ),
                ],
              )),
            ),
            Align(
              alignment: Alignment.bottomRight,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  FloatingActionButton(
                    onPressed: () {
                      context.read<AnalysisController>().resetSelected();
                      context.read<AnalysisController>().sortByCount();
                      Navigator.pop(context);
                    },
                    tooltip: 'Back',
                    child: Text('Back'),
                  ),
                  SizedBox(height: 20.h),
                  FloatingActionButton(
                    onPressed: () {
                      final resetMessage = 'Reset list: Returns any removed words and clears any highlighted words.';
                            final sortByMessage = 'Sort by: You can choose to sort the list by word frequency, word length, or alphabetically.';
                            final lengthMessage = 'Length Analysis: Shows your average sentence length and total word count.';
                            final removeShortMessage = 'Remove Short Words: Removes all words with three or fewer letters from the visible list. Use reset list to return them.';
                            final removeSelectedMessage = 'Remove Selected: Any words with a check in the second column will be removed from the visible list. Use reset list to return them.';
                            final highlightMessage = 'Show Highlighted Text: Takes you to a page with your original input, with every word you selected in the first column highlighted in the color you chose.';
                            showDialog<void>(
                              context: context,
                              builder: (context) => AlertDialog(content: Text(
                                "$resetMessage\n$sortByMessage\n$lengthMessage\n$removeShortMessage\n$removeSelectedMessage\n$highlightMessage",
                                textAlign: TextAlign.center,
                              )),
                            );
                      },
                    tooltip: 'Analysis Explanation',
                    child: Icon(Icons.question_mark_rounded),
                  ),
                ],
              ),
            ),
          ]
        ),
      )
    );
  }
}
