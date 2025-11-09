import 'package:card_application/domain/entity/user_images.dart';
import 'package:floor/floor.dart';

@dao
abstract class UserImagesDAO{
  @Query("SELECT * FROM UserImagesModel")
  Future<List<UserImagesModel>> fetchAllImages();

  @Query("SELECT * FROM UserImagesModel WHERE userid =:userid")
  Future<List<UserImagesModel>> getImagesClickByParticularUser(int userid);

  @Query('DELETE FROM UserImagesModel') 
  Future<void> deleteAllImages();

  @insert
  Future<void> insertImage(UserImagesModel image);

  
}