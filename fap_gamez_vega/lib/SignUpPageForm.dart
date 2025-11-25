import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fap_gamez_vega/LoginPageForm.dart';
import 'package:fap_gamez_vega/main.dart';

void main(){
  WidgetsFlutterBinding.ensureInitialized();
  Firebase.initializeApp();
  runApp(SignUpForm());
}

class SignUpForm extends StatelessWidget {
  const SignUpForm({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: form(),
    );
  }
}

class form extends StatefulWidget {
  const form({super.key});

  @override
  State<form> createState() => _formState();
}

class _formState extends State<form> {
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final signUpUserNameController = TextEditingController();
  final signUpPasswordController = TextEditingController();
  final confirmController = TextEditingController();
  final signUpErrorNotifier = ValueNotifier<String>("");

  var passObscured = true;
  var confirmPassObscured = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff121b22),
      appBar: AppBar(
        backgroundColor: Color(0xff121b22),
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
                  child: Image.asset('assets/Kultura.png',
                    height: 100,
                    width: 100,
                  ),
                ),
              ),
              SizedBox(height: 20),
              Container(
                padding: EdgeInsets.all(30),
                margin: EdgeInsets.symmetric(horizontal: 20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(5)),
                  color: Color(0xff1a2731),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.5),
                      spreadRadius: 5,
                      blurRadius: 7,
                      offset: Offset(8, 8), // changes position of shadow
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    ValueListenableBuilder<String>(
                      valueListenable: signUpErrorNotifier,
                      builder: (context, error, _) {
                        if (error.isEmpty) {
                          return SizedBox.shrink();
                        }
                        return Text(
                          error,
                          style: TextStyle(color: Colors.red, fontSize: 16),
                        );
                      },
                    ),
                    SizedBox(height: 10),
                    Row (
                      children: [
                        Container(
                          width: 122,
                          child: TextFormField(
                            controller: firstNameController,
                            decoration: InputDecoration(
                              fillColor: Colors.white,
                              hintText: 'First Name',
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
                        ),
                        SizedBox(width: 15),
                        Container(
                          width: 122,
                          child: TextFormField(
                            controller: lastNameController,
                            decoration: InputDecoration(
                              fillColor: Colors.white,
                              hintText: 'Last Name',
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
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                    TextFormField(
                      controller: signUpUserNameController,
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
                          borderSide: BorderSide(color: Colors.white60),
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
                    SizedBox(height: 10),
                    TextFormField(
                      controller: signUpPasswordController,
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
                    SizedBox(height: 10),
                    TextFormField(
                      controller: confirmController,
                      obscureText: confirmPassObscured,
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.lock, color: Colors.grey),
                        hintText: 'Confirm Password',
                        hintStyle: TextStyle(
                            color: Colors.white60,
                            fontSize: 12
                        ),
                        labelStyle: TextStyle(color: Colors.white),
                        suffixIcon: IconButton(
                          onPressed: () {
                            setState(() {
                              confirmPassObscured = !confirmPassObscured;
                            });
                          },
                          icon: Icon(
                              confirmPassObscured ?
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
                    SizedBox(height: 40),
                    ElevatedButton(
                      onPressed: () async {
                        var firstName = firstNameController.text;
                        var lastName = lastNameController.text;
                        var userName = signUpUserNameController.text;
                        var password = signUpPasswordController.text;
                        var confirmPass = confirmController.text;

                        if (confirmPass.isEmpty || lastName.isEmpty || firstName.isEmpty || userName.isEmpty || password.isEmpty) {
                          signUpErrorNotifier.value =
                          "Please fill in all the fields.";
                          return;
                        }

                        if (password != confirmPass) {
                          signUpErrorNotifier.value =
                          "Passwords do not match!";
                          return;
                        }

                        var querySnapshot = await FirebaseFirestore.instance
                            .collection("tbl_users")
                            .where("userName", isEqualTo: userName)
                            .get();

                        if (querySnapshot.docs.isNotEmpty) {
                          signUpErrorNotifier.value =
                          "Username is already taken!";
                          return;
                        }

                        await FirebaseFirestore.instance
                            .collection("tbl_users")
                            .add({
                          "firstname": firstName,
                          "lastname": lastName,
                          "userName": userName,
                          "password": password,
                        });

                        signUpErrorNotifier.value = "";

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("Account created successfully!"),
                            backgroundColor: Colors.green,
                            duration: Duration(seconds: 2),
                          ),
                        );

                        await Future.delayed(const Duration(seconds: 2));

                        Navigator.push(context,
                            MaterialPageRoute(builder: (context) => const LoginForm()));
                      },
                      style: ElevatedButton.styleFrom(
                        minimumSize: Size(310, 40),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(3.0),
                        ),
                        backgroundColor: Color(0xff779ddc),
                        padding: EdgeInsets.symmetric(vertical: 10),
                      ),
                      child: Text(
                        'SIGN UP',
                        style: TextStyle(
                            fontSize: 12,
                            color: Color(0xff3e5271)
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 50),
              GestureDetector(
                onTap: (){
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => LoginForm()));
                },
                child: RichText(
                  text: const TextSpan(
                    text: "Already have an account? ",
                    style: TextStyle(color: Colors.white70),
                    children: [
                      TextSpan(
                        text: "Login",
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
          )
      ),
    );
  }
}
