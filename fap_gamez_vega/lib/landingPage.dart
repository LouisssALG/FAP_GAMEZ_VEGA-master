import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fap_gamez_vega/quiz.dart';
import 'package:fap_gamez_vega/main.dart';
import 'package:fap_gamez_vega/lessondetail.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const LandingPage(username: '',));
}

class LandingPage extends StatelessWidget {
  final String username;
  const LandingPage({super.key, required this.username});

  @override
  Widget build(BuildContext context) {
    WidgetsFlutterBinding.ensureInitialized();
    Firebase.initializeApp();
    return MaterialApp(
      home: FirstPage(username: username),
    );
  }
}

class FirstPage extends StatefulWidget {
  final String username;
  const FirstPage({super.key, required this.username});

  @override
  State<FirstPage> createState() => _FirstPageState();
}

class _FirstPageState extends State<FirstPage> {

  void _areYouSure() {
    showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Are you sure?'),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text('Cancel')),
            TextButton(
                onPressed: (){
                  Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context)=> MyApp()));
                },
                child: Text('Logout')),
          ],
        )
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(18, 27, 34, 1),
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text('Dashboard', style: TextStyle(color: Colors.black)),
        actions: [
          GestureDetector(
            onTap: (){
              _areYouSure();
            },
            child: Padding(
              padding: const EdgeInsets.only(right: 20.0),
              child: Text('Logout'),
            ),
          )
        ],
      ),
      body: StreamBuilder(
        stream: FirebaseFirestore.instance.collection("tbl_modules").snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(
              child: Text(
                'No Courses Found',
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
            );
          }

          var records = snapshot.data!.docs;

          // Sort records by integer conversion of lessonID
          records.sort((a, b) {
            int lessonIDA = int.tryParse(a['lessonID'] ?? '0') ?? 0;
            int lessonIDB = int.tryParse(b['lessonID'] ?? '0') ?? 0;
            return lessonIDA.compareTo(lessonIDB);
          });

          return ListView.builder(
            padding: const EdgeInsets.all(20),
            itemCount: records.length,
            itemBuilder: (context, index) {
              var fields = records[index];
              var lessonID = fields['lessonID'] ?? '';
              var title = fields['title'] ?? 'Untitled Course';
              var difficulty = fields['difficulty'] ?? 'No difficulty Available';
              var media = fields['media'] ?? '';
              var imageUrl = fields['imageUrl'] ?? '';

              return FutureBuilder(
                future: FirebaseFirestore.instance
                    .collection("tbl_user_progress")
                    .doc("${widget.username}_${lessonID}")
                    .get(),
                builder: (context, progressSnapshot) {
                  var scoreText = "";
                  if (progressSnapshot.connectionState == ConnectionState.done &&
                      progressSnapshot.data != null &&
                      progressSnapshot.data!.exists) {
                    var progressData = progressSnapshot.data!.data()!;
                    scoreText =
                    "Score: ${progressData['score']} / ${progressData['maxScore']}";
                  }

                  return GestureDetector(
                    onTap: () {
                      print(lessonID);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => LessonDetailPage(
                            lessonID: lessonID,
                            username: widget.username,
                            media: media,
                            image: imageUrl,
                          ),
                        ),
                      );
                    },
                    child: Container(
                      margin: const EdgeInsets.symmetric(vertical: 8.0),
                      decoration: BoxDecoration(
                        color: const Color.fromRGBO(26, 29, 38, 1),
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.5),
                            spreadRadius: 5,
                            blurRadius: 7,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          imageUrl.isNotEmpty
                              ? ClipRRect(
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(10),
                              topRight: Radius.circular(10),
                            ),
                            child: Image.network(
                              imageUrl,
                              color: const Color(0xffa4bb6c).withOpacity(1),
                              colorBlendMode: BlendMode.softLight,
                              fit: BoxFit.fill,
                            ),
                          )
                              : Container(
                            height: 200,
                            color: Colors.grey,
                            child: const Center(
                              child: Icon(
                                Icons.image,
                                color: Colors.white,
                                size: 50,
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  title.toUpperCase(),
                                  style: const TextStyle(
                                    color: Color(0xffec631e),
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  difficulty,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                  ),
                                ),
                                if (scoreText.isNotEmpty)
                                  Text(
                                    scoreText,
                                    style: const TextStyle(
                                      color: Colors.green,
                                      fontSize: 14,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}


