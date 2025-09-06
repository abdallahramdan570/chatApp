import 'package:chat_app/constant.dart';
import 'package:chat_app/models/massege.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ChatMassege extends StatelessWidget {
  const ChatMassege({super.key, required this.massege});
  final Massege massege;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10),

        padding: EdgeInsets.only(left: 20, right: 20, top: 30, bottom: 30),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
            bottomRight: Radius.circular(30),
          ),
          color: kPrimaryColor,
        ),
        child: Text(
          massege.massege,
          style: TextStyle(fontSize: 20, color: Colors.white),
        ),
      ),
    );
  }
}
