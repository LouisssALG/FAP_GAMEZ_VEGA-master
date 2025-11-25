import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fap_gamez_vega/landingPage.dart';

class QuizPage extends StatefulWidget {
  final String lessonID;
  final String username; // Pass the username to track progress

  const QuizPage({super.key, required this.lessonID, required this.username});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  List<DocumentSnapshot> _questions = [];
  int _currentQuestionIndex = 0;
  int _score = 0;
  bool _isLoading = true;
  String _appBarTitle = "Quiz"; // Default AppBar title

  @override
  void initState() {
    super.initState();
    _fetchQuestions();
  }

  Future<void> _fetchQuestions() async {
    try {
      final snapshot = await FirebaseFirestore.instance
          .collection("tbl_quizzes")
          .where("lessonID", isEqualTo: widget.lessonID)
          .get();

      setState(() {
        _questions = snapshot.docs;
        _isLoading = false;
        _appBarTitle = "Quiz ${widget.lessonID}"; // Update AppBar title with lessonID
      });
    } catch (e) {
      print("Error fetching questions: $e");
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _saveProgress() async {
    try {
      final progressDoc = FirebaseFirestore.instance
          .collection("tbl_user_progress")
          .doc("${widget.username}_${widget.lessonID}");

      await progressDoc.set({
        "username": widget.username,
        "lessonID": widget.lessonID,
        "score": _score,
        "maxScore": _questions.length,
        "completedAt": FieldValue.serverTimestamp(),
      });

      print("Progress saved successfully!");
    } catch (e) {
      print("Error saving progress: $e");
    }
  }

  void _submitAnswer(String selectedAnswer) {
    final correctAnswer = _questions[_currentQuestionIndex]['correctAnswer'];
    bool isCorrect = selectedAnswer == correctAnswer;

    if (isCorrect) {
      setState(() {
        _score++;
      });
    }

    _showAnswerModal(selectedAnswer, correctAnswer, isCorrect);
  }

  void _showAnswerModal(
      String userAnswer, String correctAnswer, bool isCorrect) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color.fromRGBO(18, 27, 34, 1),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(40.0),
          child: Container(
            width: double.infinity,
            height: 200,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  "Answer Review",
                  style: TextStyle(
                    color: Color(0xffeff0f1),
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  "Your answer: $userAnswer",
                  style: const TextStyle(
                    color: Color(0xff779ddc),
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  "Correct answer: $correctAnswer",
                  style: const TextStyle(
                    color: Colors.green,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 30),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(100, 50),
                    backgroundColor: const Color(0xff779ddc),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                  onPressed: () {
                    Navigator.pop(context); // Close the modal
                    if (_currentQuestionIndex < _questions.length - 1) {
                      setState(() {
                        _currentQuestionIndex++;
                      });
                    } else {
                      _saveProgress();
                      _showResults();
                    }
                  },
                  child: Text(
                    _currentQuestionIndex < _questions.length - 1
                        ? "Next Question"
                        : "Finish Quiz",
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showResults() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color.fromRGBO(18, 27, 34, 1),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(40.0),
          child: Container(
            width: double.infinity,
            height: 200,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  "Quiz Completed",
                  style: TextStyle(
                    color: Color(0xffeff0f1),
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  "Your score: $_score / ${_questions.length}",
                  style: const TextStyle(
                    color: Color(0xff779ddc),
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 30),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(100, 50),
                    backgroundColor: const Color(0xff779ddc),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            LandingPage(username: widget.username),
                      ),
                    );
                  },
                  child: const Text(
                    "OK",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (_questions.isEmpty) {
      return Scaffold(
        backgroundColor: const Color.fromRGBO(18, 27, 34, 1),
        appBar: AppBar(
          title: Text(
            _appBarTitle, // Use the updated AppBar title
            style: const TextStyle(
              color: Colors.black,
            ),
          ),
          backgroundColor: Colors.white,
        ),
        body: Center(
          child: Text(
            "No Quiz Questions Found For Lesson ${widget.lessonID}",
            style: const TextStyle(color: Colors.white, fontSize: 18),
          ),
        ),
      );
    }

    final currentQuestion = _questions[_currentQuestionIndex];
    final questionText = currentQuestion['question'] ?? "No question text";
    final choices = List<String>.from(currentQuestion['choices'] ?? []);

    return Scaffold(
      backgroundColor: const Color.fromRGBO(18, 27, 34, 1),
      appBar: AppBar(
        title: Text(
          _appBarTitle, // Use the updated AppBar title
          style: const TextStyle(
            color: Colors.black,
          ),
        ),
        backgroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Question ${_currentQuestionIndex + 1} of ${_questions.length}",
              style: const TextStyle(
                color: Color(0xff779ddc),
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 15),
            Text(
              questionText,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xffeff0f1),
              ),
            ),
            const SizedBox(height: 20),
            ...choices.map((choice) {
              return GestureDetector(
                onTap: () => _submitAnswer(choice),
                child: Container(
                  width: double.infinity,
                  margin: const EdgeInsets.symmetric(vertical: 5.0),
                  padding: const EdgeInsets.all(12.0),
                  decoration: BoxDecoration(
                    color: const Color(0xff1a2731),
                    borderRadius: BorderRadius.circular(5),
                    border: Border.all(color: Colors.black54),
                  ),
                  child: Text(
                    choice,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xffeff0f1),
                    ),
                  ),
                ),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }
}
