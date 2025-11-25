import 'package:flutter/material.dart';
import 'LoginPageForm.dart';
import 'SignUpPageForm.dart';

void main(){
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Login(),
    );
  }
}

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Color(0xff121b22),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 100),
              child: Container(
                alignment: Alignment.center,
                child: Image.asset('assets/Kultura.png',
                  height: 200,
                  width: 200,
                ),
              ),
            ),
            SizedBox(height: 160),
            ElevatedButton(
              onPressed: (){
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder:(context) => LoginForm()
                    )
                );
              },
              child: Text('LOGIN',
                style: TextStyle(
                    color: Color(0xff3e5271)
                ),
              ),
              style: ElevatedButton.styleFrom(
                minimumSize: Size(250, 0),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(3.0),
                ),
                backgroundColor: Color(0xff779ddc),
                padding: EdgeInsets.symmetric(vertical: 15),
              ),
            ),
            SizedBox(height: 15),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => SignUpForm())
                );
              },
              child: Text(
                'SIGN UP',
                style: TextStyle(
                  color: Colors.white60,
                ),
              ),
              style: ElevatedButton.styleFrom(
                minimumSize: Size(250, 0),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(3.0),
                  side: BorderSide(
                    color: Colors.white60, // Border color
                    width: 2.0, // Border thickness
                  ),
                ),
                backgroundColor: Color(0xff779ddc).withOpacity(.0),
                padding: EdgeInsets.symmetric(vertical: 13), // Adjusted padding to account for border
              ),
            ),
          ],
        )
    );
  }
}

