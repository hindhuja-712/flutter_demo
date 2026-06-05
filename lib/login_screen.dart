import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_new/colors.dart';
import 'package:flutter_new/constants.dart';

class LoginScreen extends StatefulWidget {
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  String? _email, _password;
  bool isLogin = true;
  bool isLoading = false; // ✅ loader added

  Future<void> submit() async {
    if (!formKey.currentState!.validate()) return;

    formKey.currentState!.save();

    setState(() => isLoading = true);

    try {
      if (isLogin) {
        await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: _email!.trim(),
          password: _password!.trim(),
        );
      } else {
        await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: _email!.trim(),
          password: _password!.trim(),
        );
      }

      // ❌ REMOVE navigation
      // StreamBuilder in main.dart will handle automatically

    } on FirebaseAuthException catch (e) {
      String message = "Something went wrong";

      if (e.code == 'user-not-found') {
        message = "User not found";
      } else if (e.code == 'wrong-password') {
        message = "Wrong password";
      } else if (e.code == 'email-already-in-use') {
        message = "Email already exists";
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message)),
      );
    } finally {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: true,
      body: SingleChildScrollView(
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // IMAGE
              Stack(
                children: [
                  Image.asset(
                    bgImage,
                    height: height * 0.40,
                    width: width,
                    fit: BoxFit.cover,
                  ),
                  Container(
                    height: height * 0.40,
                    width: width,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.white,
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              Center(
                child: Text(
                  appName,
                  style: TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),

              Center(
                child: Text(
                  slogan,
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 20,
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(10),
                child: Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        primaryColor.withOpacity(0.2),
                        Colors.transparent,
                      ],
                    ),
                    border: Border(
                      left: BorderSide(color: primaryColor, width: 5),
                    ),
                  ),
                  child: Text(
                    isLogin ? "LOGIN" : "SIGNUP",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              // EMAIL
              Padding(
                padding: const EdgeInsets.all(10),
                child: TextFormField(
                  onSaved: (value) => _email = value,
                  validator: (email) {
                    if (email == null || email.isEmpty) {
                      return "Please Enter Email";
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.email, color: primaryColor),
                    labelText: "EMAIL ADDRESS",
                  ),
                ),
              ),

              // PASSWORD
              Padding(
                padding: const EdgeInsets.all(10),
                child: TextFormField(
                  obscureText: true,
                  onSaved: (value) => _password = value,
                  validator: (pass) {
                    if (pass == null || pass.isEmpty) {
                      return "Please Enter Password";
                    }
                    if (pass.length < 6) {
                      return "Min 6 characters";
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.lock, color: primaryColor),
                    labelText: "PASSWORD",
                  ),
                ),
              ),

              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {},
                  child: Text(forgetText),
                ),
              ),

              // BUTTON
              Center(
                child: SizedBox(
                  height: height * 0.08,
                  width: width - 30,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: isLoading ? null : submit,
                    child: isLoading
                        ? CircularProgressIndicator(color: Colors.white)
                        : Text(
                            isLogin ? "LOGIN" : "SIGNUP",
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.white,
                            ),
                          ),
                  ),
                ),
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(isLogin
                      ? "Don't have an account?"
                      : "Already have an account?"),
                  TextButton(
                    onPressed: () {
                      setState(() {
                        isLogin = !isLogin;
                      });
                    },
                    child: Text(
                      isLogin ? "Create Account" : "Login",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}