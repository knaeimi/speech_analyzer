/// Responsible for publishing analysis data without constructing or owning UI objects

import 'package:flutter/foundation.dart';
import 'package:speech_analyzer/models/word_frequency.dart';
import '../models/analysis_state.dart';
import '../services/text_analayzer.dart';
import 'package:flutter/material.dart';

class AnalysisController extends ChangeNotifier {
  AnalysisController({TextAnalayzer analyzer = const TextAnalayzer()}) : _analayzer = analyzer;

  final TextAnalayzer _analayzer;
  AnalysisState _state = AnalysisState();

  AnalysisState get state => _state;

  bool reSelected = false;
  bool reShortWords = false;
  int sortMethod = 0;
  List<String> sortMethods = [
    'Word count', 
    'Alphabatize', 
    'Word Length (big to small)', 
    'Word Length (small to big)'
  ]; //I am not planning on using this variable, but it explains which sort method is which

  List colors = [Colors.transparent, Colors.green,Colors.blue,Colors.red,Colors.yellow,Colors.purple]; //highlight colors

  void analyze(String text){
    _state = _analayzer.analyze(text);
    notifyListeners();
  }

  int getSortMethod(){
    return sortMethod;
  }

  List<String> getSortMethods(){
    return sortMethods;
  }

  bool getModified(){
    return reSelected || reShortWords;
  }

  bool getShortWords(){
    return reShortWords;
  }

  bool getSelected(){
    if (_state.selectedWords.isEmpty) {
      return false;
    }
    else {
      return true;
    }
  }

  bool getHighlighted(){
    if (_state.highlightedWords.isEmpty) {
      return false;
    }
    else {
      return true;
    }
  }

  void sortByCount(){
    sortMethod = 0;
    var sortedEntries = [...state.wordCounts.entries.toList()..sort((e2,e1)=>e1.value.compareTo(e2.value))];
    _state = _state.copyWith(
      displayedWords: sortedEntries
        .map((entry) => WordFrequency(word: entry.key, count: entry.value))
        .toList()
    );
    notifyListeners();
    if (reSelected){
      removeSelected();
    }
  }

  void alphabatize(){
    sortMethod = 1;
    var sortedEntries = [...state.wordCounts.entries.toList()..sort((e1,e2)=>e1.key.compareTo(e2.key))];
    _state = _state.copyWith(
      displayedWords: sortedEntries
        .map((entry) => WordFrequency(word: entry.key, count: entry.value))
        .toList()
    );
    notifyListeners();
    if (reSelected){
      removeSelected();
    }
  }

  void sortByLengthBig(){
    sortMethod = 2;
    var sortedEntries = [...state.wordCounts.entries.toList()..sort((e2,e1)=>e1.key.length.compareTo(e2.key.length))];
    _state = _state.copyWith(
      displayedWords: sortedEntries
        .map((entry) => WordFrequency(word: entry.key, count: entry.value))
        .toList()
    );
    notifyListeners();
    if (reSelected){
      removeSelected();
    }
  }

  void sortByLengthSnall(){
    sortMethod = 3;
    var sortedEntries = [...state.wordCounts.entries.toList()..sort((e1,e2)=>e1.key.length.compareTo(e2.key.length))];
    _state = _state.copyWith(
      displayedWords: sortedEntries
        .map((entry) => WordFrequency(word: entry.key, count: entry.value))
        .toList()
    );
    notifyListeners();
    if (reSelected){
      removeSelected();
    }
  }

  void resetSelected(){
    sortMethod = 0;
    reSelected = false;
    reShortWords = false;
    _state = _state.copyWith(
      selectedWords: {},
      highlightedWords: {}
    );
    notifyListeners();
  }

  void setWordSelected(String word, bool selected){
    if (!_state.displayedWords.any((entry) => entry.word == word) || _state.selectedWords.contains(word) == selected) {
      return;
    }
    final selectedWords = {..._state.selectedWords};
    if (selected){
      selectedWords.add(word);
    } else {
      selectedWords.remove(word);
    }

    _state = _state.copyWith(selectedWords: selectedWords);
    notifyListeners();
  }

  void setWordHighlighted(String word, int numColors){
    if (!_state.displayedWords.any((entry) => entry.word == word)){
      return;
    }
  
    final highlightedWords = {...state.highlightedWords};
    final colorIndex = highlightedWords[word] ?? 0; // get the next colors index, if null set to 0 which is the index of transluscent
    final nextColorIndex = colorIndex + 1;

    if (nextColorIndex < numColors) {
      highlightedWords[word] = nextColorIndex; 
    } 
    
    else { 
      highlightedWords.remove(word); // on last click (when out of range of colors) remove word from map which sets it back to translucent
    } //so this is the case where value is false in analysisPage

    _state = _state.copyWith(highlightedWords: highlightedWords);
    notifyListeners();
  }

  void clearWordCounts(){
    if (_state.wordCounts.isEmpty){
      return;
    }
    _state = _state.copyWith(wordCounts: {});
    notifyListeners();
  }

  void highlights(){
    if (_state.highlightedWords.isEmpty){
      return;
    }
    if (_state.sourceText.isEmpty){
      return;
    }

    final highlighted = [..._state.highlightedWords.keys];
    final words = _state.sourceText.split(' ');
    List<TextSpan> children = [];
    for(final word in words){
      String clean = word.toLowerCase()
        .replaceAll(RegExp(r"[,.;@#?!&$'-/()]"), '')
        .replaceAll("\n", " ")
        .replaceAll("\t"," ")
        .replaceAll("  ", " ");   
      if (highlighted.contains(clean)){
        int colorIndex = _state.highlightedWords[clean]!;
        children.add(TextSpan(
          text: "$word ",
          style: TextStyle(
              backgroundColor: colors[colorIndex],
              color: Colors.white,
              decoration: TextDecoration.none,
              fontSize: 14
            )
          )
        );
      }
      else{
        children.add(TextSpan(
          text: "$word ",
          style: TextStyle(
              color: Colors.white,
              decoration: TextDecoration.none,
              fontSize: 14
            )
          )
        );
      }
    }

    _state = _state.copyWith(showcaseText: children);
    notifyListeners();
  }

  void removeSelected(){
    reSelected = true;
    if (_state.displayedWords.isEmpty){
      return;
    }
    if (_state.wordCounts.isEmpty){
      return;
    }

    final displayed = [..._state.displayedWords];
    var selected = [];
    for(final entry in displayed){ 
      if (_state.selectedWords.contains(entry.word)){
        selected.add(entry);
      }
      else if (reShortWords & (entry.word.length<4)){
        selected.add(entry);
      }
    }
    for (final entry in selected){
      displayed.remove(entry);
    }

    _state = _state.copyWith(displayedWords: displayed);
    notifyListeners();
  }

  void removeShortWords(){
    reShortWords = true;
    if (_state.displayedWords.isEmpty){
      return;
    }
    if (_state.wordCounts.isEmpty){
      return;
    }

    final displayed = [..._state.wordCounts.entries.toList()
      ..sort((e2,e1)=>e1.value.compareTo(e2.value))];
    var selected = [];
    for(final entry in displayed){ 
      if (entry.key.length<4){
        selected.add(entry);
      }
      else if (reSelected & _state.selectedWords.contains(entry.key)) {
        selected.add(entry);
      }
    }
    for (final entry in selected){
      displayed.remove(entry);
    }

    final updated = displayed
        .map((entry) => WordFrequency(word: entry.key, count: entry.value))
        .toList();
    _state = _state.copyWith(displayedWords: updated);
    notifyListeners();
  }

  double averageSentenceLength(){
    return _analayzer.averageSentenceLength(_state.sourceText);
  }

  double totalWordCount(){
    return _analayzer.totalWordCount(_state.sourceText);
  }
}