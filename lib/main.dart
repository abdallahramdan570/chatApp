import 'package:chat_app/firebase_options.dart';
import 'package:chat_app/screens/chatpage.dart';
import 'package:chat_app/screens/login_page.dart';
import 'package:chat_app/screens/resgister_page.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(ChatApp());
}
class ChatApp extends StatelessWidget {
  const ChatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp( 
      debugShowCheckedModeBanner: false,
      routes: {
        SignUp.id: (context) => SignUp(),
       LoginPage.id: (context) => LoginPage(),
        Chatpage.id: (context) => Chatpage(),
      },
      home: LoginPage()
      // LoginPage(),
    );
  }
}