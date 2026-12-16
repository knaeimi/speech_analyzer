/// An immutable snapshot of the analysis data displayed by the app

import 'word_frequency.dart';
import 'package:flutter/material.dart';

class AnalysisState {
  AnalysisState({
    this.sourceText = '',
    Map<String, int> wordCounts = const {},
    List<WordFrequency> displayedWords = const [],
    Set<String> selectedWords = const {},
    Map<String, int> highlightedWords = const{},
    List<TextSpan> showcaseText = const []
  }) : wordCounts = Map.unmodifiable(wordCounts),
       displayedWords = List.unmodifiable(displayedWords),
       selectedWords = Set.unmodifiable(selectedWords),
       highlightedWords = Map.unmodifiable(highlightedWords),
       showcaseText = List.unmodifiable(showcaseText);

  final String sourceText;
  final Map<String, int> wordCounts;
  final List<WordFrequency> displayedWords;
  final Set<String> selectedWords;
  final Map<String, int> highlightedWords;
  final List<TextSpan> showcaseText;

  AnalysisState copyWith({
    Map<String, int>? wordCounts,
    List<WordFrequency>? displayedWords,
    Set<String>? selectedWords,
    Map<String, int>? highlightedWords,
    List<TextSpan>? showcaseText
  }) {
    return AnalysisState(sourceText: sourceText,
    wordCounts: wordCounts ?? this.wordCounts,
    displayedWords: displayedWords ?? this.displayedWords,
    selectedWords: selectedWords ?? this.selectedWords,
    highlightedWords: highlightedWords ?? this.highlightedWords,
    showcaseText: showcaseText ?? this.showcaseText
    );
  }
}