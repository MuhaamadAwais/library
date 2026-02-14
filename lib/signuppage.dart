import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:librarystore/signinpage.dart';

class Signuppage extends StatefulWidget {
  const Signuppage({super.key});

  @override
  State<Signuppage> createState() => _SignuppageState();
}

class _SignuppageState extends State<Signuppage> {
  @override
  Widget build(BuildContext context) {
    // final namecontroller = TextEditingController();
    final emailcontroller = TextEditingController();
    final passwordcontroller = TextEditingController();
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    Future<void> signuo() async {
      if (emailcontroller.text.isEmpty || passwordcontroller.text.isEmpty) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Please fill all fields")));
      }
      try {
        await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: emailcontroller.text.trim(),
          password: passwordcontroller.text.trim(),
        );
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("A new User Added")));
        context.go('/fragment');
      } on FirebaseAuthException catch (e) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(e.message.toString())));
      }
    }

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SafeArea(
        child: Scaffold(
          backgroundColor: Colors.white,
          body: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                SizedBox(height: 20),
                // image
                SizedBox(
                  width: width,
                  height: height * 0.3,
                  child: Image.asset(
                    'assets/images/sigup.jpg',
                    fit: BoxFit.cover,
                  ),
                ),
                //  text
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Create an account",
                      style: TextStyle(
                        color: Colors.blue.shade300,
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                  ],
                ),

                // textfields
                SizedBox(
                  width: width * 0.8,
                  height: height * 0.1,
                  child: TextFormField(
                    keyboardType: TextInputType.emailAddress,
                    controller: emailcontroller,
                    decoration: InputDecoration(
                      hintText: 'Email',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(width: 5, color: Colors.black),
                      ),
                    ),
                  ),
                ),

                SizedBox(
                  width: width * 0.8,
                  height: height * 0.1,
                  child: TextFormField(
                    keyboardType: TextInputType.visiblePassword,
                    controller: passwordcontroller,
                    decoration: InputDecoration(
                      hintText: 'Password',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(width: 5, color: Colors.black),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 10),
                // terms and condtion
                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Already have an account?",
                        style: TextStyle(color: Colors.black),
                      ),
                      SizedBox(
                        width: width * 0.4,
                        child: Column(
                          children: [
                            Text(
                              "Terms & Condition",
                              style: TextStyle(color: Colors.blue.shade300),
                            ),
                            Container(
                              width: width * 0.3,
                              height: 2,
                              color: Colors.blue.shade300,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                // sigup
                SizedBox(height: 20),

                GestureDetector(
                  onTap: () {
                    signuo();
                  },
                  child: Container(
                    width: width * 0.7,
                    height: height * 0.07,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Colors.blue.shade300,
                    ),
                    child: Center(
                      child: Text(
                        "Sign up",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
                // text
                SizedBox(height: 40),
                Center(
                  child: Text(
                    "Already have an account?",
                    style: TextStyle(color: Colors.black),
                  ),
                ),
                // signin
                SizedBox(height: 10),
                GestureDetector(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (context) => Signinpage()),
                    );
                  },
                  child: SizedBox(
                    width: width * 0.2,
                    child: Column(
                      children: [
                        SizedBox(
                          width: width * 0.2,
                          child: Text(
                            "Sign in",
                            style: TextStyle(
                              color: Colors.blue.shade300,
                              fontWeight: FontWeight.bold,
                              fontSize: 20,
                            ),
                          ),
                        ),
                        SizedBox(
                          width: width * 0.2,
                          child: Container(
                            width: width * 0.2,
                            height: 2,
                            color: Colors.blue.shade300,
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
      ),
    );
  }
}
