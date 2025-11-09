import 'package:floor/floor.dart';

@entity
class UserImagesModel{
  @PrimaryKey(autoGenerate: true)
  int? id;
  int userid;
  String image_path;

  UserImagesModel({this.id, required this.userid,required this.image_path});

factory UserImagesModel.fromJson(Map<String, dynamic> json) {

    return UserImagesModel(

      id: json['id'] as int?,

      userid: json['userid'] as int,

      image_path: json['image_path'] as String,

    );

  }
 
}