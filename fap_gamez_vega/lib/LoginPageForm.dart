import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fap_gamez_vega/landingPage.dart';
import 'package:fap_gamez_vega/SignUpPageForm.dart';
import 'package:fap_gamez_vega/main.dart';

void main() {
  runApp(const LoginForm());
}

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final TextEditingController userNameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final ValueNotifier<String> loginErrorNotifier = ValueNotifier<String>("");

  bool passObscured = true;

  @override
  Widget build(BuildContext context) {
    WidgetsFlutterBinding.ensureInitialized();
    Firebase.initializeApp();
    return MaterialApp(
      home: Scaffold(
        backgroundColor: const Color(0xff121b22),
        appBar: AppBar(
          backgroundColor: const Color(0xff121b22),
          leading: IconButton(
            onPressed: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => const MyApp()));
            },
            icon: const Icon(Icons.arrow_back, color: Colors.white60),
          ),
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 0),
                child: Container(
                  alignment: Alignment.center,
                  child: Image.asset(
                    'assets/Kultura.png',
                    height: 100,
                    width: 100,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(30),
                margin: const EdgeInsets.symmetric(horizontal: 20),
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.all(Radius.circular(5)),
                  color: const Color(0xff1a2731),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.5),
                      spreadRadius: 5,
                      blurRadius: 7,
                      offset: const Offset(8, 8),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    const SizedBox(height: 10),
                    // Error message
                    ValueListenableBuilder<String>(
                      valueListenable: loginErrorNotifier,
                      builder: (context, error, _) {
                        if (error.isEmpty) {
                          return const SizedBox.shrink();
                        }
                        return Text(
                          error,
                          style: const TextStyle(color: Colors.red, fontSize: 16),
                        );
                      },
                    ),
                    const SizedBox(height: 10),
                    // Username field
                    TextFormField(
                      controller: userNameController,
                      decoration: InputDecoration(
                        fillColor: Colors.white,
                        hintText: 'Username',
                        hintStyle: TextStyle(
                            color: Colors.white60,
                            fontSize: 12
                        ),
                        prefixIcon: Icon(Icons.person, color: Colors.grey),
                        labelStyle: TextStyle(color: Colors.white),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(5.0),
                          borderSide: BorderSide.none,
                        ),
                        enabledBorder: UnderlineInputBorder(
                          borderRadius: BorderRadius.circular(5.0),
                          borderSide: BorderSide(color: Colors.white),
                        ),
                        focusedBorder: UnderlineInputBorder(
                          borderRadius: BorderRadius.circular(5.0),
                          borderSide: BorderSide(color: Colors.white60),
                        ),
                      ),
                      style: TextStyle(color: Colors.white),
                      cursorColor: Colors.white60,
                    ),
                    const SizedBox(height: 20),
                    // Password field
                    TextFormField(
                      controller: passwordController,
                      obscureText: passObscured,
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.lock, color: Colors.grey),
                        hintText: 'Password',
                        hintStyle: TextStyle(
                            color: Colors.white60,
                            fontSize: 12
                        ),
                        labelStyle: TextStyle(color: Colors.white),
                        suffixIcon: IconButton(
                          onPressed: () {
                            setState(() {
                              passObscured = !passObscured;
                            });
                          },
                          icon: Icon(
                              passObscured ?
                              Icons.visibility_off : Icons.visibility
                          ),
                          color: Colors.grey,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(5.0),
                          borderSide: BorderSide.none,
                        ),
                        enabledBorder: UnderlineInputBorder(
                          borderRadius: BorderRadius.circular(5.0),
                          borderSide: BorderSide(color: Colors.white),
                        ),
                        focusedBorder: UnderlineInputBorder(
                          borderRadius: BorderRadius.circular(5.0),
                          borderSide: BorderSide(color: Colors.white60),
                        ),
                      ),
                      style: TextStyle(color: Colors.white),
                      cursorColor: Colors.white60,
                    ),
                    const SizedBox(height: 40),
                    // Login button
                    ElevatedButton(
                      onPressed: () async {
                        var username = userNameController.text.trim();
                        var password = passwordController.text.trim();

                        if (username.isEmpty || password.isEmpty) {
                          loginErrorNotifier.value =
                          "Please fill in all the fields.";
                          return;
                        }

                        try {
                          var querySnapshot = await FirebaseFirestore.instance
                              .collection("tbl_users")
                              .where("userName", isEqualTo: username)
                              .where("password", isEqualTo: password)
                              .get();

                          if (querySnapshot.docs.isEmpty) {
                            loginErrorNotifier.value =
                            "Invalid username or password!";
                          } else {
                            loginErrorNotifier.value = "";
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Login successful!"),
                                backgroundColor: Colors.green,
                              ),
                            );

                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => LandingPage(
                                      username: username,
                                    )));
                          }
                        } catch (e) {
                          loginErrorNotifier.value =
                          "An error occurred. Please try again later.";
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        minimumSize: Size(250, 0),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(3.0),
                        ),
                        backgroundColor: Color(0xff779ddc),
                        padding: EdgeInsets.symmetric(vertical: 15),
                      ),
                      child: const Text(
                        'LOGIN',
                        style: TextStyle(fontSize: 18, color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 50),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const SignUpForm()));
                },
                child: RichText(
                  text: const TextSpan(
                    text: "Don't have an account? ",
                    style: TextStyle(color: Colors.white70),
                    children: [
                      TextSpan(
                        text: "Sign up",
                        style: TextStyle(
                          color: Colors.blueAccent,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    userNameController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}