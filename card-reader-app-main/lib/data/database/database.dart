
import 'dart:async';
import 'package:card_application/data/database/userdataDAO.dart';
import 'package:card_application/data/database/userimagesDAO.dart';
import 'package:card_application/domain/entity/user_data.dart';
import 'package:card_application/domain/entity/user_images.dart';
import 'package:sqflite/sqflite.dart' as sqflite;
import 'package:floor/floor.dart';

import 'package:card_application/data/database/registeruserDAO.dart';
import 'package:card_application/domain/entity/user_register.dart';

part 'database.g.dart';

@Database(version: 1, entities: [UserRegistrationModel,UserImagesModel,UserDataModel])
abstract class AppDatabase extends FloorDatabase {
  RegisterUserDAO get registerUserDAO;
  UserImagesDAO get userImagesDAO;
  UserDataDAO get userDataDAO;
} 