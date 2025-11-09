
import 'package:card_application/domain/entity/user_data.dart';
import 'package:floor/floor.dart';

@dao
abstract class UserDataDAO{
  @Query("SELECT * FROM UserDataModel")
  Future<List<UserDataModel>> getAllUsersData();

  @Query('DELETE FROM UserDataModel') 
  Future<void> deleteAllUsersData();

  @Query('SELECT * FROM UserDataModel WHERE userid=:userid')
  Future<List<UserDataModel>> getUserdataByUserId(int userid);

  @Query('SELECT * FROM UserDataModel WHERE id=:id')
  Future<UserDataModel?> getCardById(int id);

  @Query('SELECT * FROM UserDataModel WHERE phone=:phone LIMIT 1')
  Future<UserDataModel?> getUserdataByPhone(String phone);

  @insert
  Future<void> insertUserData(UserDataModel userdata);

  @update
  Future<void> updateUserData(UserDataModel userdata);

  
}