import 'dart:math';

import 'package:chat_app/constant.dart';
import 'package:chat_app/helper/show_snackBor.dart';
import 'package:chat_app/screens/chatpage.dart';
import 'package:chat_app/screens/login_page.dart';
import 'package:chat_app/widgets/costum_botton.dart';
import 'package:chat_app/widgets/costum_textField.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class SignUp extends StatefulWidget {
  SignUp({super.key});
  static const String id = "sign_up";

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  String? email, password, firstName, lastName;

  GlobalKey<FormState> formKrey = GlobalKey();

  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return ModalProgressHUD(
      inAsyncCall: isLoading,
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        backgroundColor: kPrimaryColor,
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Form(
              key: formKrey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(height: 60),
                  Image.asset("assets/images/scholar.png"),

                  Text(
                    "Scholar Chat",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 30,
                      fontFamily: "Pacifico-Regular",
                    ),
                  ),
                  SizedBox(height: 20),
                  Row(
                    children: [
                      Text(
                        "Sign Up",
                        style: TextStyle(color: Colors.white, fontSize: 30),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  CostumFormTextfield(
                    hintText: "First Name",
                    onChanged: (data) {
                      firstName = data;
                    },
                  ),
                  SizedBox(height: 10),
                  CostumFormTextfield(
                    hintText: "Last Name",
                    onChanged: (data) {
                      lastName = data;
                    },
                  ),
                  SizedBox(height: 10),

                  CostumFormTextfield(
                    onChanged: (data) {
                      email = data;
                    },
                    hintText: "Email",
                  ),
                  SizedBox(height: 10),
                  CostumFormTextfield(
                    onChanged: (data) {
                      password = data;
                    },
                    hintText: "Password",
                  ),

                  SizedBox(height: 20),

                  CostumBotton(
                    onTap: () async {
                      if (formKrey.currentState!.validate()) {
                        isLoading = true;
                        setState(() {});
                        try {
                          await signUp();
                         
                          Navigator.pushNamed(context, Chatpage.id, arguments: email);
                        } on FirebaseAuthException catch (e) {
                          if (e.code == 'weak-password') {
                            showSnackBar(
                              context,
                              'The password provided is too weak.',
                            );
                          } else if (e.code == 'email-already-in-use') {
                            showSnackBar(
                              context,
                              "The account already exists for that email.",
                            );
                          }
                        } catch (e) {
                          showSnackBar(
                            context,
                            "An error occurred. Please try again.",
                          );
                        }
                        isLoading = false;
                        setState(() {});
                      } else {
                        showSnackBar(
                          context,
                          "Please fill all fields correctly",
                        );
                      }
                    },
                    text: "Sign Up",
                  ),
                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Already have an account?",
                        style: TextStyle(color: Colors.white, fontSize: 15),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Text(
                          "  login",
                          style: TextStyle(
                            color: Color(0xffC7EDE6),
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> signUp() async {
    UserCredential userCredential = await FirebaseAuth.instance
        .createUserWithEmailAndPassword(email: email!, password: password!);
  }
}
