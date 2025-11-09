import 'package:floor/floor.dart';

@entity
class UserDataModel{
  @PrimaryKey(autoGenerate: true)
  int? id;
  int userid;
  String name;
  String phone;
  String email;
  String address;
  String card_image;

  UserDataModel({this.id,required this.userid, required this.name,required this.phone,required this.email,required this.address,required this.card_image,});

factory UserDataModel.fromJson(Map<String, dynamic> json) {

    return UserDataModel(

      id: json['id'] as int?,

      userid: json['userid'] as int,

      name: json['name'] as String,

      phone: json['phone'] as String,

      email: json['email'] as String,

      address: json['address'] as String,

      card_image: json['email'] as String,

    
    );

  }
 
}