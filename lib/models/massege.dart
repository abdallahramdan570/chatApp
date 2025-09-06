import 'package:chat_app/constant.dart';

class Massege {
  final String massege;
  final String Id;
  Massege(this.massege, this.Id);
  factory Massege.fromJson( jsonData) {
    return Massege(jsonData[kMessage].toString() ,jsonData["Id"].toString() );
  }
}
