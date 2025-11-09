import 'package:floor/floor.dart';

@entity
class UserRegistrationModel{
  @PrimaryKey(autoGenerate: true)
  int? id;
  String name;
  String email;
  int phone_no;
  String password;

  UserRegistrationModel({this.id, required this.name,required this.email,required this.phone_no,required this.password});

factory UserRegistrationModel.fromJson(Map<String, dynamic> json) {

    return UserRegistrationModel(

      id: json['id'] as int?,

      name: json['name'] as String,

      email: json['email'] as String,

      phone_no: json['phone_no'] as int,

      password: json['password'] as String,

    );

  }
 
}