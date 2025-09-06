import 'package:chat_app/constant.dart';
import 'package:chat_app/helper/show_snackBor.dart';
import 'package:chat_app/screens/chatpage.dart';
import 'package:chat_app/screens/login_page.dart';
import 'package:chat_app/screens/resgister_page.dart';
import 'package:chat_app/widgets/costum_botton.dart';
import 'package:chat_app/widgets/costum_textField.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class LoginPage extends StatefulWidget {
  LoginPage({super.key});
  static String id = "Login";

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  String? email, password;

  GlobalKey<FormState> formKrey = GlobalKey();

  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return ModalProgressHUD(
      inAsyncCall: isLoading,
      child: Scaffold(
        backgroundColor: kPrimaryColor,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Form(
            key: formKrey,
            child: Column(
              // crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset("assets/images/scholar.png"),

                Text(
                  "Scholar Chat",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                    fontFamily: "Pacifico-Regular",
                  ),
                ),

                Row(
                  children: [
                    Text(
                      "LOGIN",
                      style: TextStyle(color: Colors.white, fontSize: 30),
                    ),
                  ],
                ),
                SizedBox(height: 10),

                CostumFormTextfield(
                  hintText: "Email",
                  onChanged: (data) => email = data,
                ),
                SizedBox(height: 10),
                CostumFormTextfield(
                  hintText: "Password",
                  onChanged: (data) => password = data,
                ),

                SizedBox(height: 20),

                CostumBotton(
                  onTap: () async {
                    if (formKrey.currentState!.validate()) {
                      isLoading = true;
                      setState(() {});
                      try {
                        await LoginPage();
 Navigator.pushNamed(context, Chatpage.id);
                      } on FirebaseAuthException catch (e) {
                        if (e.code == 'user-not-found') {
                          showSnackBar(
                            context,
                            "No user found for that email.",);
                        } else if (e.code == 'wrong-password') {
                          showSnackBar(
                            context,
                            "Wrong password provided for that user.",);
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
                      showSnackBar(context, "Please fill in all fields.");
                    }
                  },

                  text: "Login",
                ),
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Don't have an account?",
                      style: TextStyle(color: Colors.white, fontSize: 15),
                    ),

                    GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(context,SignUp.id , arguments: email);
                      },
                      child: Text(
                        "  Sign Up",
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
    );
  }

  Future<void> LoginPage() async {
    UserCredential userCredential = await FirebaseAuth.instance
        .signInWithEmailAndPassword(email: email!, password: password!);
    print(userCredential.user!.email);
  }
}
