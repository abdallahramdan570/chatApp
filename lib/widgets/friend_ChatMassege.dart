import 'package:chat_app/models/massege.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class FriendChatMassege extends StatelessWidget {
  const FriendChatMassege({super.key, required this.massege});
  final Massege massege;
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: Container(
        margin: EdgeInsets.all(15),

        padding: EdgeInsets.only(left: 20, right: 20, top: 30, bottom: 30),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
            bottomLeft: Radius.circular(30),
          ),
          color: Colors.blue,
        ),

        child: Text(
          massege.massege,
          style: TextStyle(fontSize: 20, color: Colors.black),
        ),
      ),
    );
  }
}
