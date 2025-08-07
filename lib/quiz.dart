import 'package:flutter/material.dart';
import 'package:quizapp/data/questions.dart';
import 'package:quizapp/question_page.dart';
import 'frontpage.dart';
import 'results_screen.dart';

class Quiz extends StatefulWidget {
  const Quiz({super.key});

  @override
  State<Quiz> createState() => _QuizState();
}

class _QuizState extends State<Quiz> {
  var activeScreen = 'frontpage';
  List<String> selectedAnswers = [];

  void restart() {
    setState(() {
      selectedAnswers = [];
      activeScreen = 'frontpage';
    });
  }

  void screenChange() {
    setState(() {
      activeScreen = 'questions';
    });
  }

  void chooseAnswer(String answer) {
    selectedAnswers.add(answer);
    if (selectedAnswers.length == questions.length) {
      setState(() {
        activeScreen = 'resultscreen';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    Widget screenWidget = FrontPage(screenChange);

    if (activeScreen == 'questions') {
      screenWidget = QuestionPage(onSelectAnswer: chooseAnswer);
    }
    if (activeScreen == 'resultscreen') {
      screenWidget = ResultsScreen(
        chosenAnswers: selectedAnswers,
        restart: restart,
      );
    }
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              const Color.fromARGB(255, 69, 13, 167),
              const Color.fromARGB(255, 146, 39, 176),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: screenWidget,
      ),
    );
  }
}
