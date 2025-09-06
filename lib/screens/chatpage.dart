import 'package:chat_app/constant.dart';
import 'package:chat_app/models/massege.dart';
import 'package:chat_app/widgets/chatMassege.dart';
import 'package:chat_app/widgets/friend_ChatMassege.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:flutter/material.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';

class Chatpage extends StatelessWidget {
  static String id = "Chatpage";
  CollectionReference masseges = FirebaseFirestore.instance.collection(
    kMessagesCollection,
  );
  final controller = ScrollController();
  TextEditingController Controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
var email = ModalRoute.of(context)!.settings.arguments;

    return StreamBuilder<QuerySnapshot>(
      stream: masseges.orderBy(kCreatedAt, descending: true).snapshots(),

      // الاستماع للتغييرات في مجموعة الرسائل
      // واستخدامها لتحديث
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          List<Massege> massegeList = [];
          for (int i = 0; i < snapshot.data!.docs.length; i++) {
            massegeList.add(Massege.fromJson(snapshot.data!.docs[i]));
          }

          // إذا كانت البيانات موجودة

          return Scaffold(
            appBar: AppBar(
              automaticallyImplyLeading: false,
              title: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(kimageUrl, height: 70),
                  Text(
                    "Chat Page",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontFamily: "Pacifico-Regular",
                    ),
                  ),
                ],
              ),
              backgroundColor: kPrimaryColor,
              centerTitle: true,
            ),
            body: Column(
              children: [
                Expanded(
  child: ListView.builder(
    reverse: true,
    controller: controller,
    itemCount: massegeList.length,
    itemBuilder: (context, index) {
      final message = massegeList[index];

      return message.Id == email
          ? ChatMassege(massege: message)         // رسائل المستخدم الحالي
          : FriendChatMassege(massege: message); // رسائل الطرف التاني
    },
  ),
),

                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: TextField(
                    controller: Controller,
                    onSubmitted: (data) {
                      masseges.add({
                        kMessage: data,
                        kCreatedAt: DateTime.now(), "Id": email,
                      });
                      Controller.clear();
                      controller.animateTo(0, duration:Duration(microseconds: 3), curve: Curves.easeInOut);
                    },
                    decoration: InputDecoration(
                      hintText: "Type your message here...",
                      filled: true,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: kPrimaryColor),
                      ),
                      suffixIcon: IconButton(
                        icon: Icon(Icons.send),
                        onPressed: () {
                          // Handle send action
                        },
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        } else if (snapshot.connectionState == ConnectionState.waiting) {
          return Padding(
            padding: const EdgeInsets.all(50.0),
            child: CircularProgressIndicator(),
          ); // أثناء التحميل
        } else if (snapshot.hasError) {
          return Text('Error: ${snapshot.error}'); // في حالة الخطأ
        } else {
          return Text('No Data');
        }
      },
    );
  }
}


