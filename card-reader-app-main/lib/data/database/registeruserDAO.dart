import 'package:card_application/domain/entity/user_register.dart';
import 'package:floor/floor.dart';

@dao
abstract class RegisterUserDAO{
  @Query("SELECT * FROM UserRegistrationModel")
  Future<List<UserRegistrationModel>> getAllRegisterUser();

  @Query('DELETE FROM UserRegistrationModel') 
  Future<void> deleteAllUsers();

  @Query('SELECT * FROM UserRegistrationModel WHERE phone_no=:phone LIMIT 1')
  Future<UserRegistrationModel?> getUserbyPhone(String phone);

  @insert
  Future<void> insertUser(UserRegistrationModel user);

  
}