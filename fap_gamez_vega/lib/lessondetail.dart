import 'package:flutter/material.dart';
import 'package:fap_gamez_vega/quiz.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class LessonDetailPage extends StatelessWidget {
  final String username;
  final String lessonID;
  final String media; // Video URL
  final String image; // Image URL

  const LessonDetailPage({
    super.key,
    required this.username,
    required this.lessonID,
    required this.media,
    required this.image,
  });

  // Function to launch the URL
  void _launchURL(BuildContext context, String url) async {
    final Uri uri = Uri.parse(url);

    if (await canLaunchUrl(uri)) {
      await launchUrl(
        uri,
        mode: LaunchMode.externalApplication, // Ensures external apps handle the URL
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Unable to open the link"),
        ),
      );
    }
  }


  // Function to check if the quiz has already been taken
  Future<bool> _checkIfQuizTaken() async {
    final progressDoc = await FirebaseFirestore.instance
        .collection("tbl_user_progress")
        .doc("${username}_$lessonID")
        .get();
    return progressDoc.exists;
  }

  // Show modal asking if the user wants to retake the quiz
  void _showRetakeModal(BuildContext context) {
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
                  "Retake Quiz",
                  style: TextStyle(
                    color: Color(0xffeff0f1),
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  "You have already completed this quiz. Would you like to retake it?",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 30),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(100, 50),
                        backgroundColor: Colors.red,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                      onPressed: () {
                        Navigator.pop(context); // Close the modal
                      },
                      child: const Text(
                        "Cancel",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),
                    ),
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
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => QuizPage(
                              lessonID: lessonID,
                              username: username,
                            ),
                          ),
                        );
                      },
                      child: const Text(
                        "Retake",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ],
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
    return Scaffold(
      backgroundColor: const Color.fromRGBO(18, 27, 34, 1),
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text(
          'Lesson Details',
          style: TextStyle(color: Colors.black),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text(
              "Watch the video and view the image before proceeding to the quiz",
              style: TextStyle(
                color: Color(0xff779ddc),
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            // Display clickable media link
            media.isNotEmpty
                ? GestureDetector(
              onTap: () => _launchURL(context, media),
              child: Container(
                child: Column(
                  children: [
                    image.isNotEmpty
                        ? ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.network(
                        image,
                        height: 200,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    )
                        : const Text(
                      "No image available",
                      style: TextStyle(color: Colors.white),
                    ),
                    Text(
                      "Watch Video",
                      style: const TextStyle(
                        color: Colors.blueAccent,
                        fontSize: 16,
                        decoration: TextDecoration.underline,
                      ),
                      textAlign: TextAlign.center,
                    ),

                  ],
                )
              )
            )
                : const Text(
              "No video available",
              style: TextStyle(color: Colors.white),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () async {
                bool quizTaken = await _checkIfQuizTaken();
                if (quizTaken) {
                  _showRetakeModal(context);
                } else {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => QuizPage(
                        lessonID: lessonID,
                        username: username,
                      ),
                    ),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xff779ddc),
                padding:
                const EdgeInsets.symmetric(vertical: 15, horizontal: 40),
              ),
              child: const Text(
                "Proceed to Quiz",
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
