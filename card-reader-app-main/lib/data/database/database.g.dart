// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// **************************************************************************
// FloorGenerator
// **************************************************************************

abstract class $AppDatabaseBuilderContract {
  /// Adds migrations to the builder.
  $AppDatabaseBuilderContract addMigrations(List<Migration> migrations);

  /// Adds a database [Callback] to the builder.
  $AppDatabaseBuilderContract addCallback(Callback callback);

  /// Creates the database and initializes it.
  Future<AppDatabase> build();
}

// ignore: avoid_classes_with_only_static_members
class $FloorAppDatabase {
  /// Creates a database builder for a persistent database.
  /// Once a database is built, you should keep a reference to it and re-use it.
  static $AppDatabaseBuilderContract databaseBuilder(String name) =>
      _$AppDatabaseBuilder(name);

  /// Creates a database builder for an in memory database.
  /// Information stored in an in memory database disappears when the process is killed.
  /// Once a database is built, you should keep a reference to it and re-use it.
  static $AppDatabaseBuilderContract inMemoryDatabaseBuilder() =>
      _$AppDatabaseBuilder(null);
}

class _$AppDatabaseBuilder implements $AppDatabaseBuilderContract {
  _$AppDatabaseBuilder(this.name);

  final String? name;

  final List<Migration> _migrations = [];

  Callback? _callback;

  @override
  $AppDatabaseBuilderContract addMigrations(List<Migration> migrations) {
    _migrations.addAll(migrations);
    return this;
  }

  @override
  $AppDatabaseBuilderContract addCallback(Callback callback) {
    _callback = callback;
    return this;
  }

  @override
  Future<AppDatabase> build() async {
    final path = name != null
        ? await sqfliteDatabaseFactory.getDatabasePath(name!)
        : ':memory:';
    final database = _$AppDatabase();
    database.database = await database.open(
      path,
      _migrations,
      _callback,
    );
    return database;
  }
}

class _$AppDatabase extends AppDatabase {
  _$AppDatabase([StreamController<String>? listener]) {
    changeListener = listener ?? StreamController<String>.broadcast();
  }

  RegisterUserDAO? _registerUserDAOInstance;

  UserImagesDAO? _userImagesDAOInstance;

  UserDataDAO? _userDataDAOInstance;

  Future<sqflite.Database> open(
    String path,
    List<Migration> migrations, [
    Callback? callback,
  ]) async {
    final databaseOptions = sqflite.OpenDatabaseOptions(
      version: 1,
      onConfigure: (database) async {
        await database.execute('PRAGMA foreign_keys = ON');
        await callback?.onConfigure?.call(database);
      },
      onOpen: (database) async {
        await callback?.onOpen?.call(database);
      },
      onUpgrade: (database, startVersion, endVersion) async {
        await MigrationAdapter.runMigrations(
            database, startVersion, endVersion, migrations);

        await callback?.onUpgrade?.call(database, startVersion, endVersion);
      },
      onCreate: (database, version) async {
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `UserRegistrationModel` (`id` INTEGER PRIMARY KEY AUTOINCREMENT, `name` TEXT NOT NULL, `email` TEXT NOT NULL, `phone_no` INTEGER NOT NULL, `password` TEXT NOT NULL)');
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `UserImagesModel` (`id` INTEGER PRIMARY KEY AUTOINCREMENT, `userid` INTEGER NOT NULL, `image_path` TEXT NOT NULL)');
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `UserDataModel` (`id` INTEGER PRIMARY KEY AUTOINCREMENT, `userid` INTEGER NOT NULL, `name` TEXT NOT NULL, `phone` TEXT NOT NULL, `email` TEXT NOT NULL, `address` TEXT NOT NULL, `card_image` TEXT NOT NULL)');

        await callback?.onCreate?.call(database, version);
      },
    );
    return sqfliteDatabaseFactory.openDatabase(path, options: databaseOptions);
  }

  @override
  RegisterUserDAO get registerUserDAO {
    return _registerUserDAOInstance ??=
        _$RegisterUserDAO(database, changeListener);
  }

  @override
  UserImagesDAO get userImagesDAO {
    return _userImagesDAOInstance ??= _$UserImagesDAO(database, changeListener);
  }

  @override
  UserDataDAO get userDataDAO {
    return _userDataDAOInstance ??= _$UserDataDAO(database, changeListener);
  }
}

class _$RegisterUserDAO extends RegisterUserDAO {
  _$RegisterUserDAO(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _userRegistrationModelInsertionAdapter = InsertionAdapter(
            database,
            'UserRegistrationModel',
            (UserRegistrationModel item) => <String, Object?>{
                  'id': item.id,
                  'name': item.name,
                  'email': item.email,
                  'phone_no': item.phone_no,
                  'password': item.password
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<UserRegistrationModel>
      _userRegistrationModelInsertionAdapter;

  @override
  Future<List<UserRegistrationModel>> getAllRegisterUser() async {
    return _queryAdapter.queryList('SELECT * FROM UserRegistrationModel',
        mapper: (Map<String, Object?> row) => UserRegistrationModel(
            id: row['id'] as int?,
            name: row['name'] as String,
            email: row['email'] as String,
            phone_no: row['phone_no'] as int,
            password: row['password'] as String));
  }

  @override
  Future<void> deleteAllUsers() async {
    await _queryAdapter.queryNoReturn('DELETE FROM UserRegistrationModel');
  }

  @override
  Future<UserRegistrationModel?> getUserbyPhone(String phone) async {
    return _queryAdapter.query(
        'SELECT * FROM UserRegistrationModel WHERE phone_no=?1 LIMIT 1',
        mapper: (Map<String, Object?> row) => UserRegistrationModel(
            id: row['id'] as int?,
            name: row['name'] as String,
            email: row['email'] as String,
            phone_no: row['phone_no'] as int,
            password: row['password'] as String),
        arguments: [phone]);
  }

  @override
  Future<void> insertUser(UserRegistrationModel user) async {
    await _userRegistrationModelInsertionAdapter.insert(
        user, OnConflictStrategy.abort);
  }
}

class _$UserImagesDAO extends UserImagesDAO {
  _$UserImagesDAO(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _userImagesModelInsertionAdapter = InsertionAdapter(
            database,
            'UserImagesModel',
            (UserImagesModel item) => <String, Object?>{
                  'id': item.id,
                  'userid': item.userid,
                  'image_path': item.image_path
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<UserImagesModel> _userImagesModelInsertionAdapter;

  @override
  Future<List<UserImagesModel>> fetchAllImages() async {
    return _queryAdapter.queryList('SELECT * FROM UserImagesModel',
        mapper: (Map<String, Object?> row) => UserImagesModel(
            id: row['id'] as int?,
            userid: row['userid'] as int,
            image_path: row['image_path'] as String));
  }

  @override
  Future<List<UserImagesModel>> getImagesClickByParticularUser(
      int userid) async {
    return _queryAdapter.queryList(
        'SELECT * FROM UserImagesModel WHERE userid =?1',
        mapper: (Map<String, Object?> row) => UserImagesModel(
            id: row['id'] as int?,
            userid: row['userid'] as int,
            image_path: row['image_path'] as String),
        arguments: [userid]);
  }

  @override
  Future<void> deleteAllImages() async {
    await _queryAdapter.queryNoReturn('DELETE FROM UserImagesModel');
  }

  @override
  Future<void> insertImage(UserImagesModel image) async {
    await _userImagesModelInsertionAdapter.insert(
        image, OnConflictStrategy.abort);
  }
}

class _$UserDataDAO extends UserDataDAO {
  _$UserDataDAO(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _userDataModelInsertionAdapter = InsertionAdapter(
            database,
            'UserDataModel',
            (UserDataModel item) => <String, Object?>{
                  'id': item.id,
                  'userid': item.userid,
                  'name': item.name,
                  'phone': item.phone,
                  'email': item.email,
                  'address': item.address,
                  'card_image': item.card_image
                }),
        _userDataModelUpdateAdapter = UpdateAdapter(
            database,
            'UserDataModel',
            ['id'],
            (UserDataModel item) => <String, Object?>{
                  'id': item.id,
                  'userid': item.userid,
                  'name': item.name,
                  'phone': item.phone,
                  'email': item.email,
                  'address': item.address,
                  'card_image': item.card_image
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<UserDataModel> _userDataModelInsertionAdapter;

  final UpdateAdapter<UserDataModel> _userDataModelUpdateAdapter;

  @override
  Future<List<UserDataModel>> getAllUsersData() async {
    return _queryAdapter.queryList('SELECT * FROM UserDataModel',
        mapper: (Map<String, Object?> row) => UserDataModel(
            id: row['id'] as int?,
            userid: row['userid'] as int,
            name: row['name'] as String,
            phone: row['phone'] as String,
            email: row['email'] as String,
            address: row['address'] as String,
            card_image: row['card_image'] as String));
  }

  @override
  Future<void> deleteAllUsersData() async {
    await _queryAdapter.queryNoReturn('DELETE FROM UserDataModel');
  }

  @override
  Future<List<UserDataModel>> getUserdataByUserId(int userid) async {
    return _queryAdapter.queryList(
        'SELECT * FROM UserDataModel WHERE userid=?1',
        mapper: (Map<String, Object?> row) => UserDataModel(
            id: row['id'] as int?,
            userid: row['userid'] as int,
            name: row['name'] as String,
            phone: row['phone'] as String,
            email: row['email'] as String,
            address: row['address'] as String,
            card_image: row['card_image'] as String),
        arguments: [userid]);
  }

  @override
  Future<UserDataModel?> getCardById(int id) async {
    return _queryAdapter.query('SELECT * FROM UserDataModel WHERE id=?1',
        mapper: (Map<String, Object?> row) => UserDataModel(
            id: row['id'] as int?,
            userid: row['userid'] as int,
            name: row['name'] as String,
            phone: row['phone'] as String,
            email: row['email'] as String,
            address: row['address'] as String,
            card_image: row['card_image'] as String),
        arguments: [id]);
  }

  @override
  Future<UserDataModel?> getUserdataByPhone(String phone) async {
    return _queryAdapter.query(
        'SELECT * FROM UserDataModel WHERE phone=?1 LIMIT 1',
        mapper: (Map<String, Object?> row) => UserDataModel(
            id: row['id'] as int?,
            userid: row['userid'] as int,
            name: row['name'] as String,
            phone: row['phone'] as String,
            email: row['email'] as String,
            address: row['address'] as String,
            card_image: row['card_image'] as String),
        arguments: [phone]);
  }

  @override
  Future<void> insertUserData(UserDataModel userdata) async {
    await _userDataModelInsertionAdapter.insert(
        userdata, OnConflictStrategy.abort);
  }

  @override
  Future<void> updateUserData(UserDataModel userdata) async {
    await _userDataModelUpdateAdapter.update(
        userdata, OnConflictStrategy.abort);
  }
}
