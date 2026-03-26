// // // // // import 'package:sqflite/sqflite.dart';
// // // // // import 'package:path/path.dart';
// // // // //
// // // // // class DatabaseHelper {
// // // // //
// // // // //   static final DatabaseHelper instance = DatabaseHelper._init();
// // // // //   static Database? _database;
// // // // //
// // // // //   DatabaseHelper._init();
// // // // //
// // // // //   Future<Database> get database async {
// // // // //
// // // // //     if (_database != null) return _database!;
// // // // //
// // // // //     _database = await _initDB('matrimony.db');
// // // // //     return _database!;
// // // // //   }
// // // // //
// // // // //   Future<Database> _initDB(String filePath) async {
// // // // //
// // // // //     final dbPath = await getDatabasesPath();
// // // // //     final path = join(dbPath, filePath);
// // // // //
// // // // //     return await openDatabase(
// // // // //       path,
// // // // //       version: 1,
// // // // //       onCreate: _createDB,
// // // // //     );
// // // // //   }
// // // // //
// // // // //   Future _createDB(Database db, int version) async {
// // // // //
// // // // //     await db.execute('''
// // // // //     CREATE TABLE users(
// // // // //       id INTEGER PRIMARY KEY AUTOINCREMENT,
// // // // //       name TEXT,
// // // // //       email TEXT,
// // // // //       password TEXT,
// // // // //       age INTEGER,
// // // // //       city TEXT,
// // // // //       bio TEXT
// // // // //     )
// // // // //     ''');
// // // // //
// // // // //     await db.execute('''
// // // // //     CREATE TABLE interests(
// // // // //       id INTEGER PRIMARY KEY AUTOINCREMENT,
// // // // //       sender TEXT,
// // // // //       receiver TEXT,
// // // // //       status TEXT
// // // // //     )
// // // // //     ''');
// // // // //
// // // // //     await db.execute('''
// // // // //     CREATE TABLE meetings(
// // // // //       id INTEGER PRIMARY KEY AUTOINCREMENT,
// // // // //       user1 TEXT,
// // // // //       user2 TEXT,
// // // // //       date TEXT,
// // // // //       place TEXT
// // // // //     )
// // // // //     ''');
// // // // //   }
// // // // // }
// // // //
// // // // import 'package:sqflite/sqflite.dart';
// // // // import 'package:path/path.dart';
// // // //
// // // // class DatabaseHelper {
// // // //
// // // //   static final DatabaseHelper instance = DatabaseHelper._init();
// // // //   static Database? _database;
// // // //
// // // //   DatabaseHelper._init();
// // // //
// // // //   Future<Database> get database async {
// // // //     if (_database != null) return _database!;
// // // //     _database = await _initDB('matrimony.db');
// // // //     return _database!;
// // // //   }
// // // //
// // // //   Future<Database> _initDB(String filePath) async {
// // // //     final dbPath = await getDatabasesPath();
// // // //     final path = join(dbPath, filePath);
// // // //
// // // //     return await openDatabase(
// // // //       path,
// // // //       version: 1,
// // // //       onCreate: _createDB,
// // // //     );
// // // //   }
// // // //
// // // //   Future _createDB(Database db, int version) async {
// // // //
// // // //     await db.execute('''
// // // //     CREATE TABLE users(
// // // //       id INTEGER PRIMARY KEY AUTOINCREMENT,
// // // //       name TEXT,
// // // //       email TEXT UNIQUE,
// // // //       password TEXT,
// // // //       age INTEGER,
// // // //       city TEXT,
// // // //       bio TEXT
// // // //     )
// // // //     ''');
// // // //
// // // //     await db.execute('''
// // // //     CREATE TABLE interests(
// // // //       id INTEGER PRIMARY KEY AUTOINCREMENT,
// // // //       sender TEXT,
// // // //       receiver TEXT,
// // // //       status TEXT
// // // //     )
// // // //     ''');
// // // //
// // // //     await db.execute('''
// // // //     CREATE TABLE meetings(
// // // //       id INTEGER PRIMARY KEY AUTOINCREMENT,
// // // //       user1 TEXT,
// // // //       user2 TEXT,
// // // //       date TEXT,
// // // //       place TEXT
// // // //     )
// // // //     ''');
// // // //   }
// // // //
// // // //   // ================= USER METHODS =================
// // // //
// // // //   // INSERT USER (REGISTER)
// // // //   Future<int> insertUser(Map<String, dynamic> row) async {
// // // //     final db = await instance.database;
// // // //     return await db.insert('users', row);
// // // //   }
// // // //
// // // //   // GET ALL USERS
// // // //   Future<List<Map<String, dynamic>>> getAllUsers() async {
// // // //     final db = await instance.database;
// // // //     return await db.query('users');
// // // //   }
// // // //
// // // //   // LOGIN CHECK
// // // //   Future<Map<String, dynamic>?> login(String email, String password) async {
// // // //     final db = await instance.database;
// // // //
// // // //     final result = await db.query(
// // // //       'users',
// // // //       where: 'email = ? AND password = ?',
// // // //       whereArgs: [email, password],
// // // //     );
// // // //
// // // //     if (result.isNotEmpty) {
// // // //       return result.first;
// // // //     } else {
// // // //       return null;
// // // //     }
// // // //   }
// // // //
// // // //   // UPDATE USER
// // // //   Future<int> updateUser(Map<String, dynamic> row, int id) async {
// // // //     final db = await instance.database;
// // // //     return await db.update(
// // // //       'users',
// // // //       row,
// // // //       where: 'id = ?',
// // // //       whereArgs: [id],
// // // //     );
// // // //   }
// // // //
// // // //   // DELETE USER
// // // //   Future<int> deleteUser(int id) async {
// // // //     final db = await instance.database;
// // // //     return await db.delete(
// // // //       'users',
// // // //       where: 'id = ?',
// // // //       whereArgs: [id],
// // // //     );
// // // //   }
// // // //
// // // //   // ================= INTEREST METHODS =================
// // // //
// // // //   // SEND INTEREST
// // // //   Future<int> sendInterest(Map<String, dynamic> row) async {
// // // //     final db = await instance.database;
// // // //     return await db.insert('interests', row);
// // // //   }
// // // //
// // // //   // GET RECEIVED INTERESTS
// // // //   Future<List<Map<String, dynamic>>> getReceivedInterests(String email) async {
// // // //     final db = await instance.database;
// // // //
// // // //     return await db.query(
// // // //       'interests',
// // // //       where: 'receiver = ?',
// // // //       whereArgs: [email],
// // // //     );
// // // //   }
// // // //
// // // //   // UPDATE INTEREST STATUS (accept/reject)
// // // //   Future<int> updateInterestStatus(int id, String status) async {
// // // //     final db = await instance.database;
// // // //
// // // //     return await db.update(
// // // //       'interests',
// // // //       {'status': status},
// // // //       where: 'id = ?',
// // // //       whereArgs: [id],
// // // //     );
// // // //   }
// // // //
// // // //   // ================= MEETING METHODS =================
// // // //
// // // //   // CREATE MEETING
// // // //   Future<int> createMeeting(Map<String, dynamic> row) async {
// // // //     final db = await instance.database;
// // // //     return await db.insert('meetings', row);
// // // //   }
// // // //
// // // //   // GET MEETINGS
// // // //   Future<List<Map<String, dynamic>>> getMeetings(String email) async {
// // // //     final db = await instance.database;
// // // //
// // // //     return await db.query(
// // // //       'meetings',
// // // //       where: 'user1 = ? OR user2 = ?',
// // // //       whereArgs: [email, email],
// // // //     );
// // // //   }
// // // //
// // // //   // DELETE MEETING
// // // //   Future<int> deleteMeeting(int id) async {
// // // //     final db = await instance.database;
// // // //     return await db.delete(
// // // //       'meetings',
// // // //       where: 'id = ?',
// // // //       whereArgs: [id],
// // // //     );
// // // //   }
// // // //
// // // // }
// // //
// // // import 'package:sqflite/sqflite.dart';
// // // import 'package:path/path.dart';
// // //
// // // class DatabaseHelper {
// // //
// // //   static final DatabaseHelper instance = DatabaseHelper._init();
// // //   static Database? _database;
// // //
// // //   DatabaseHelper._init();
// // //
// // //   Future<Database> get database async {
// // //     if (_database != null) return _database!;
// // //     _database = await _initDB('matrimony.db');
// // //     return _database!;
// // //   }
// // //
// // //   Future<Database> _initDB(String filePath) async {
// // //     final dbPath = await getDatabasesPath();
// // //     final path = join(dbPath, filePath);
// // //
// // //     return await openDatabase(
// // //       path,
// // //       version: 1, // 🔥 version increase (IMPORTANT)
// // //       onCreate: _createDB,
// // //       onUpgrade: _onUpgrade,
// // //     );
// // //   }
// // //
// // //   /// 🔥 CREATE TABLES
// // //   Future _createDB(Database db, int version) async {
// // //
// // //     await db.execute('''
// // //     CREATE TABLE users(
// // //   id INTEGER PRIMARY KEY AUTOINCREMENT,
// // //   name TEXT,
// // //   email TEXT UNIQUE,
// // //   password TEXT,
// // //   age INTEGER,
// // //   city TEXT,
// // //   bio TEXT,
// // //   isFavorite INTEGER DEFAULT 0
// // //     )
// // //     ''');
// // //
// // //     await db.execute('''
// // //     CREATE TABLE interests(
// // //       id INTEGER PRIMARY KEY AUTOINCREMENT,
// // //       sender TEXT,
// // //       receiver TEXT,
// // //       status TEXT,
// // //       meetingFixed INTEGER DEFAULT 0
// // //     )
// // //     ''');
// // //
// // //     await db.execute('''
// // //     CREATE TABLE meetings(
// // //       id INTEGER PRIMARY KEY AUTOINCREMENT,
// // //       user1 TEXT,
// // //       user2 TEXT,
// // //       date TEXT,
// // //       city TEXT,
// // //       place TEXT,
// // //       status TEXT,
// // //       cancelReason TEXT
// // //     )
// // //     ''');
// // //   }
// // //
// // //   /// 🔥 HANDLE DATABASE UPDATE (VERY IMPORTANT)
// // //   Future _onUpgrade(Database db, int oldVersion, int newVersion) async {
// // //       await db.execute('ALTER TABLE interests ADD COLUMN meetingFixed INTEGER DEFAULT 0');
// // //
// // //       await db.execute('ALTER TABLE meetings ADD COLUMN city TEXT');
// // //       await db.execute('ALTER TABLE meetings ADD COLUMN status TEXT');
// // //       await db.execute('ALTER TABLE meetings ADD COLUMN cancelReason TEXT');
// // //   }
// // //
// // //   // ================= USER METHODS =================
// // //
// // //   Future<int> insertUser(Map<String, dynamic> row) async {
// // //     final db = await instance.database;
// // //     return await db.insert('users', row);
// // //   }
// // //
// // //   Future<List<Map<String, dynamic>>> getAllUsers() async {
// // //     final db = await instance.database;
// // //     return await db.query('users');
// // //   }
// // //
// // //   Future<Map<String, dynamic>?> login(String email, String password) async {
// // //     final db = await instance.database;
// // //
// // //     final result = await db.query(
// // //       'users',
// // //       where: 'email = ? AND password = ?',
// // //       whereArgs: [email, password],
// // //     );
// // //
// // //     return result.isNotEmpty ? result.first : null;
// // //   }
// // //
// // //   Future<int> updateUser(Map<String, dynamic> row, int id) async {
// // //     final db = await instance.database;
// // //     return await db.update(
// // //       'users',
// // //       row,
// // //       where: 'id = ?',
// // //       whereArgs: [id],
// // //     );
// // //   }
// // //
// // //   Future<int> deleteUser(int id) async {
// // //     final db = await instance.database;
// // //     return await db.delete(
// // //       'users',
// // //       where: 'id = ?',
// // //       whereArgs: [id],
// // //     );
// // //   }
// // //
// // //   Future<int> toggleFavorite(int id, bool value) async {
// // //     final db = await instance.database;
// // //     return await db.update(
// // //       'users',
// // //       {'isFavorite': value ? 1 : 0},
// // //       where: 'id = ?',
// // //       whereArgs: [id],
// // //     );
// // //   }
// // //
// // //   // ================= INTEREST METHODS =================
// // //
// // //   Future<int> sendInterest(Map<String, dynamic> row) async {
// // //     final db = await instance.database;
// // //     return await db.insert('interests', row);
// // //   }
// // //
// // //   Future<List<Map<String, dynamic>>> getSentInterests(String email) async {
// // //     final db = await instance.database;
// // //
// // //     return await db.query(
// // //       'interests',
// // //       where: 'sender = ?',
// // //       whereArgs: [email],
// // //     );
// // //   }
// // //
// // //   Future<List<Map<String, dynamic>>> getReceivedInterests(String email) async {
// // //     final db = await instance.database;
// // //
// // //     return await db.query(
// // //       'interests',
// // //       where: 'receiver = ?',
// // //       whereArgs: [email],
// // //     );
// // //   }
// // //
// // //   Future<int> updateInterestStatus(int id, String status) async {
// // //     final db = await instance.database;
// // //
// // //     return await db.update(
// // //       'interests',
// // //       {'status': status},
// // //       where: 'id = ?',
// // //       whereArgs: [id],
// // //     );
// // //   }
// // //
// // //   // ================= MEETING METHODS =================
// // //
// // //   Future<int> createMeeting(Map<String, dynamic> row) async {
// // //     final db = await instance.database;
// // //     return await db.insert('meetings', row);
// // //   }
// // //
// // //   Future<List<Map<String, dynamic>>> getMeetings(String email) async {
// // //     final db = await instance.database;
// // //
// // //     return await db.query(
// // //       'meetings',
// // //       where: 'user1 = ? OR user2 = ?',
// // //       whereArgs: [email, email],
// // //     );
// // //   }
// // //
// // //   Future<int> updateMeeting(Map<String, dynamic> row, int id) async {
// // //     final db = await instance.database;
// // //
// // //     return await db.update(
// // //       'meetings',
// // //       row,
// // //       where: 'id = ?',
// // //       whereArgs: [id],
// // //     );
// // //   }
// // //
// // //   Future<int> deleteMeeting(int id) async {
// // //     final db = await instance.database;
// // //     return await db.delete(
// // //       'meetings',
// // //       where: 'id = ?',
// // //       whereArgs: [id],
// // //     );
// // //   }
// // // }
// //
// // import 'package:sqflite/sqflite.dart';
// // import 'package:path/path.dart';
// //
// // class DatabaseHelper {
// //   static final DatabaseHelper instance = DatabaseHelper._init();
// //   static Database? _database;
// //
// //   DatabaseHelper._init();
// //
// //   Future<Database> get database async {
// //     if (_database != null) return _database!;
// //     _database = await _initDB('matrimony.db');
// //     return _database!;
// //   }
// //
// //   Future<Database> _initDB(String filePath) async {
// //     final dbPath = await getDatabasesPath();
// //     final path = join(dbPath, filePath);
// //
// //     return await openDatabase(
// //       path,
// //       version: 2, // 🔥 IMPORTANT UPDATED
// //       onCreate: _createDB,
// //       onUpgrade: _onUpgrade,
// //     );
// //   }
// //
// //   /// 🔥 CREATE TABLES
// //   Future _createDB(Database db, int version) async {
// //     await db.execute('''
// //     CREATE TABLE users(
// //       id INTEGER PRIMARY KEY AUTOINCREMENT,
// //       name TEXT,
// //       email TEXT UNIQUE,
// //       password TEXT,
// //       age INTEGER,
// //       city TEXT,
// //       bio TEXT,
// //       isFavorite INTEGER DEFAULT 0
// //     )
// //     ''');
// //
// //     await db.execute('''
// //     CREATE TABLE interests(
// //       id INTEGER PRIMARY KEY AUTOINCREMENT,
// //       sender TEXT,
// //       receiver TEXT,
// //       status TEXT,
// //       meetingFixed INTEGER DEFAULT 0
// //     )
// //     ''');
// //
// //     await db.execute('''
// //     CREATE TABLE meetings(
// //       id INTEGER PRIMARY KEY AUTOINCREMENT,
// //       user1 TEXT,
// //       user2 TEXT,
// //       date TEXT,
// //       city TEXT,
// //       place TEXT,
// //       status TEXT,
// //       cancelReason TEXT
// //     )
// //     ''');
// //
// //     await db.execute('''
// //     CREATE TABLE favourites (
// //       id INTEGER PRIMARY KEY AUTOINCREMENT,
// //       user_email TEXT,
// //       fav_user_email TEXT
// //     )
// //     ''');
// //   }
// //
// //   /// 🔥 HANDLE DATABASE UPDATE
// //   Future _onUpgrade(Database db, int oldVersion, int newVersion) async {
// //     if (oldVersion < 2) {
// //       await db.execute(
// //         'ALTER TABLE users ADD COLUMN isFavorite INTEGER DEFAULT 0',
// //       );
// //
// //       await db.execute(
// //         'ALTER TABLE interests ADD COLUMN meetingFixed INTEGER DEFAULT 0',
// //       );
// //
// //       await db.execute('ALTER TABLE meetings ADD COLUMN city TEXT');
// //       await db.execute('ALTER TABLE meetings ADD COLUMN status TEXT');
// //       await db.execute('ALTER TABLE meetings ADD COLUMN cancelReason TEXT');
// //     }
// //   }
// //
// //   // ================= USER METHODS =================
// //
// //   Future<int> insertUser(Map<String, dynamic> row) async {
// //     final db = await instance.database;
// //     return await db.insert('users', row);
// //   }
// //
// //   Future<List<Map<String, dynamic>>> getAllUsers() async {
// //     final db = await instance.database;
// //     return await db.query('users');
// //   }
// //
// //   Future<Map<String, dynamic>?> login(String email, String password) async {
// //     final db = await instance.database;
// //
// //     final result = await db.query(
// //       'users',
// //       where: 'email = ? AND password = ?',
// //       whereArgs: [email, password],
// //     );
// //
// //     return result.isNotEmpty ? result.first : null;
// //   }
// //
// //   Future<int> updateUser(Map<String, dynamic> row, int id) async {
// //     final db = await instance.database;
// //     return await db.update('users', row, where: 'id = ?', whereArgs: [id]);
// //   }
// //
// //   Future<int> deleteUser(int id) async {
// //     final db = await instance.database;
// //     return await db.delete('users', where: 'id = ?', whereArgs: [id]);
// //   }
// //
// //   /// ⭐ Toggle favourite
// //   Future<int> addFavourite(String userEmail, String favEmail) async {
// //     final db = await instance.database;
// //
// //     return await db.insert('favourites', {
// //       'user_email': userEmail,
// //       'fav_user_email': favEmail,
// //     });
// //   }
// //
// //   Future<int> removeFavourite(String userEmail, String favEmail) async {
// //     final db = await instance.database;
// //
// //     return await db.delete(
// //       'favourites',
// //       where: 'user_email = ? AND fav_user_email = ?',
// //       whereArgs: [userEmail, favEmail],
// //     );
// //   }
// //
// //   Future<void> toggleFavourite(int id, int value) async {
// //     final db = await instance.database;
// //
// //     await db.update(
// //       'users',
// //       {'isFavorite': value},
// //       where: 'id = ?',
// //       whereArgs: [id],
// //     );
// //   }
// //
// //   /// ⭐ Get favourite users
// //   Future<List<Map<String, dynamic>>> getFavouriteUsers(String email) async {
// //     final db = await instance.database;
// //
// //     return await db.query('users', where: 'isFavorite = ?', whereArgs: [1]);
// //   }
// //
// //   /// ⭐ Toggle Favorite
// //   Future<int> toggleFavorite(int id, bool value) async {
// //     final db = await instance.database;
// //     return await db.update(
// //       'users',
// //       {'isFavorite': value ? 1 : 0},
// //       where: 'id = ?',
// //       whereArgs: [id],
// //     );
// //   }
// //
// //   /// 🔍 Search Users
// //   Future<List<Map<String, dynamic>>> searchUsers(String keyword) async {
// //     final db = await instance.database;
// //
// //     return await db.query(
// //       'users',
// //       where: 'name LIKE ? OR city LIKE ?',
// //       whereArgs: ['%$keyword%', '%$keyword%'],
// //     );
// //   }
// //
// //   /// ⭐ Get Favorite Users
// //   Future<List<Map<String, dynamic>>> getFavoriteUsers() async {
// //     final db = await instance.database;
// //
// //     return await db.query('users', where: 'isFavorite = ?', whereArgs: [1]);
// //   }
// //
// //   // ================= INTEREST METHODS =================
// //
// //   Future<List<Map<String, dynamic>>> getAllInterests() async {
// //     final db = await instance.database;
// //     return await db.query('interests');
// //   }
// //
// //   Future<int> sendInterest(Map<String, dynamic> row) async {
// //     final db = await instance.database;
// //     return await db.insert('interests', row);
// //   }
// //
// //   Future<List<Map<String, dynamic>>> getSentInterests(String email) async {
// //     final db = await instance.database;
// //
// //     return await db.query('interests', where: 'sender = ?', whereArgs: [email]);
// //   }
// //
// //   Future<List<Map<String, dynamic>>> getReceivedInterests(String email) async {
// //     final db = await instance.database;
// //
// //     return await db.query(
// //       'interests',
// //       where: 'receiver = ?',
// //       whereArgs: [email],
// //     );
// //   }
// //
// //   Future<int> updateInterestStatus(int id, String status) async {
// //     final db = await instance.database;
// //
// //     return await db.update(
// //       'interests',
// //       {'status': status},
// //       where: 'id = ?',
// //       whereArgs: [id],
// //     );
// //   }
// //
// //   // ================= MEETING METHODS =================
// //
// //   Future<int> createMeeting(Map<String, dynamic> row) async {
// //     final db = await instance.database;
// //     return await db.insert('meetings', row);
// //   }
// //
// //   Future<List<Map<String, dynamic>>> getMeetings(String email) async {
// //     final db = await instance.database;
// //
// //     return await db.query(
// //       'meetings',
// //       where: 'user1 = ? OR user2 = ?',
// //       whereArgs: [email, email],
// //     );
// //   }
// //
// //   Future<int> updateMeeting(Map<String, dynamic> row, int id) async {
// //     final db = await instance.database;
// //
// //     return await db.update('meetings', row, where: 'id = ?', whereArgs: [id]);
// //   }
// //
// //   Future<int> deleteMeeting(int id) async {
// //     final db = await instance.database;
// //     return await db.delete('meetings', where: 'id = ?', whereArgs: [id]);
// //   }
// // }
//
//
// // // // import 'package:sqflite/sqflite.dart';
// // // // import 'package:path/path.dart';
// // // //
// // // // class DatabaseHelper {
// // // //
// // // //   static final DatabaseHelper instance = DatabaseHelper._init();
// // // //   static Database? _database;
// // // //
// // // //   DatabaseHelper._init();
// // // //
// // // //   Future<Database> get database async {
// // // //
// // // //     if (_database != null) return _database!;
// // // //
// // // //     _database = await _initDB('matrimony.db');
// // // //     return _database!;
// // // //   }
// // // //
// // // //   Future<Database> _initDB(String filePath) async {
// // // //
// // // //     final dbPath = await getDatabasesPath();
// // // //     final path = join(dbPath, filePath);
// // // //
// // // //     return await openDatabase(
// // // //       path,
// // // //       version: 1,
// // // //       onCreate: _createDB,
// // // //     );
// // // //   }
// // // //
// // // //   Future _createDB(Database db, int version) async {
// // // //
// // // //     await db.execute('''
// // // //     CREATE TABLE users(
// // // //       id INTEGER PRIMARY KEY AUTOINCREMENT,
// // // //       name TEXT,
// // // //       email TEXT,
// // // //       password TEXT,
// // // //       age INTEGER,
// // // //       city TEXT,
// // // //       bio TEXT
// // // //     )
// // // //     ''');
// // // //
// // // //     await db.execute('''
// // // //     CREATE TABLE interests(
// // // //       id INTEGER PRIMARY KEY AUTOINCREMENT,
// // // //       sender TEXT,
// // // //       receiver TEXT,
// // // //       status TEXT
// // // //     )
// // // //     ''');
// // // //
// // // //     await db.execute('''
// // // //     CREATE TABLE meetings(
// // // //       id INTEGER PRIMARY KEY AUTOINCREMENT,
// // // //       user1 TEXT,
// // // //       user2 TEXT,
// // // //       date TEXT,
// // // //       place TEXT
// // // //     )
// // // //     ''');
// // // //   }
// // // // }
// // //
// // // import 'package:sqflite/sqflite.dart';
// // // import 'package:path/path.dart';
// // //
// // // class DatabaseHelper {
// // //
// // //   static final DatabaseHelper instance = DatabaseHelper._init();
// // //   static Database? _database;
// // //
// // //   DatabaseHelper._init();
// // //
// // //   Future<Database> get database async {
// // //     if (_database != null) return _database!;
// // //     _database = await _initDB('matrimony.db');
// // //     return _database!;
// // //   }
// // //
// // //   Future<Database> _initDB(String filePath) async {
// // //     final dbPath = await getDatabasesPath();
// // //     final path = join(dbPath, filePath);
// // //
// // //     return await openDatabase(
// // //       path,
// // //       version: 1,
// // //       onCreate: _createDB,
// // //     );
// // //   }
// // //
// // //   Future _createDB(Database db, int version) async {
// // //
// // //     await db.execute('''
// // //     CREATE TABLE users(
// // //       id INTEGER PRIMARY KEY AUTOINCREMENT,
// // //       name TEXT,
// // //       email TEXT UNIQUE,
// // //       password TEXT,
// // //       age INTEGER,
// // //       city TEXT,
// // //       bio TEXT
// // //     )
// // //     ''');
// // //
// // //     await db.execute('''
// // //     CREATE TABLE interests(
// // //       id INTEGER PRIMARY KEY AUTOINCREMENT,
// // //       sender TEXT,
// // //       receiver TEXT,
// // //       status TEXT
// // //     )
// // //     ''');
// // //
// // //     await db.execute('''
// // //     CREATE TABLE meetings(
// // //       id INTEGER PRIMARY KEY AUTOINCREMENT,
// // //       user1 TEXT,
// // //       user2 TEXT,
// // //       date TEXT,
// // //       place TEXT
// // //     )
// // //     ''');
// // //   }
// // //
// // //   // ================= USER METHODS =================
// // //
// // //   // INSERT USER (REGISTER)
// // //   Future<int> insertUser(Map<String, dynamic> row) async {
// // //     final db = await instance.database;
// // //     return await db.insert('users', row);
// // //   }
// // //
// // //   // GET ALL USERS
// // //   Future<List<Map<String, dynamic>>> getAllUsers() async {
// // //     final db = await instance.database;
// // //     return await db.query('users');
// // //   }
// // //
// // //   // LOGIN CHECK
// // //   Future<Map<String, dynamic>?> login(String email, String password) async {
// // //     final db = await instance.database;
// // //
// // //     final result = await db.query(
// // //       'users',
// // //       where: 'email = ? AND password = ?',
// // //       whereArgs: [email, password],
// // //     );
// // //
// // //     if (result.isNotEmpty) {
// // //       return result.first;
// // //     } else {
// // //       return null;
// // //     }
// // //   }
// // //
// // //   // UPDATE USER
// // //   Future<int> updateUser(Map<String, dynamic> row, int id) async {
// // //     final db = await instance.database;
// // //     return await db.update(
// // //       'users',
// // //       row,
// // //       where: 'id = ?',
// // //       whereArgs: [id],
// // //     );
// // //   }
// // //
// // //   // DELETE USER
// // //   Future<int> deleteUser(int id) async {
// // //     final db = await instance.database;
// // //     return await db.delete(
// // //       'users',
// // //       where: 'id = ?',
// // //       whereArgs: [id],
// // //     );
// // //   }
// // //
// // //   // ================= INTEREST METHODS =================
// // //
// // //   // SEND INTEREST
// // //   Future<int> sendInterest(Map<String, dynamic> row) async {
// // //     final db = await instance.database;
// // //     return await db.insert('interests', row);
// // //   }
// // //
// // //   // GET RECEIVED INTERESTS
// // //   Future<List<Map<String, dynamic>>> getReceivedInterests(String email) async {
// // //     final db = await instance.database;
// // //
// // //     return await db.query(
// // //       'interests',
// // //       where: 'receiver = ?',
// // //       whereArgs: [email],
// // //     );
// // //   }
// // //
// // //   // UPDATE INTEREST STATUS (accept/reject)
// // //   Future<int> updateInterestStatus(int id, String status) async {
// // //     final db = await instance.database;
// // //
// // //     return await db.update(
// // //       'interests',
// // //       {'status': status},
// // //       where: 'id = ?',
// // //       whereArgs: [id],
// // //     );
// // //   }
// // //
// // //   // ================= MEETING METHODS =================
// // //
// // //   // CREATE MEETING
// // //   Future<int> createMeeting(Map<String, dynamic> row) async {
// // //     final db = await instance.database;
// // //     return await db.insert('meetings', row);
// // //   }
// // //
// // //   // GET MEETINGS
// // //   Future<List<Map<String, dynamic>>> getMeetings(String email) async {
// // //     final db = await instance.database;
// // //
// // //     return await db.query(
// // //       'meetings',
// // //       where: 'user1 = ? OR user2 = ?',
// // //       whereArgs: [email, email],
// // //     );
// // //   }
// // //
// // //   // DELETE MEETING
// // //   Future<int> deleteMeeting(int id) async {
// // //     final db = await instance.database;
// // //     return await db.delete(
// // //       'meetings',
// // //       where: 'id = ?',
// // //       whereArgs: [id],
// // //     );
// // //   }
// // //
// // // }
// //
// // import 'package:sqflite/sqflite.dart';
// // import 'package:path/path.dart';
// //
// // class DatabaseHelper {
// //
// //   static final DatabaseHelper instance = DatabaseHelper._init();
// //   static Database? _database;
// //
// //   DatabaseHelper._init();
// //
// //   Future<Database> get database async {
// //     if (_database != null) return _database!;
// //     _database = await _initDB('matrimony.db');
// //     return _database!;
// //   }
// //
// //   Future<Database> _initDB(String filePath) async {
// //     final dbPath = await getDatabasesPath();
// //     final path = join(dbPath, filePath);
// //
// //     return await openDatabase(
// //       path,
// //       version: 1, // 🔥 version increase (IMPORTANT)
// //       onCreate: _createDB,
// //       onUpgrade: _onUpgrade,
// //     );
// //   }
// //
// //   /// 🔥 CREATE TABLES
// //   Future _createDB(Database db, int version) async {
// //
// //     await db.execute('''
// //     CREATE TABLE users(
// //   id INTEGER PRIMARY KEY AUTOINCREMENT,
// //   name TEXT,
// //   email TEXT UNIQUE,
// //   password TEXT,
// //   age INTEGER,
// //   city TEXT,
// //   bio TEXT,
// //   isFavorite INTEGER DEFAULT 0
// //     )
// //     ''');
// //
// //     await db.execute('''
// //     CREATE TABLE interests(
// //       id INTEGER PRIMARY KEY AUTOINCREMENT,
// //       sender TEXT,
// //       receiver TEXT,
// //       status TEXT,
// //       meetingFixed INTEGER DEFAULT 0
// //     )
// //     ''');
// //
// //     await db.execute('''
// //     CREATE TABLE meetings(
// //       id INTEGER PRIMARY KEY AUTOINCREMENT,
// //       user1 TEXT,
// //       user2 TEXT,
// //       date TEXT,
// //       city TEXT,
// //       place TEXT,
// //       status TEXT,
// //       cancelReason TEXT
// //     )
// //     ''');
// //   }
// //
// //   /// 🔥 HANDLE DATABASE UPDATE (VERY IMPORTANT)
// //   Future _onUpgrade(Database db, int oldVersion, int newVersion) async {
// //       await db.execute('ALTER TABLE interests ADD COLUMN meetingFixed INTEGER DEFAULT 0');
// //
// //       await db.execute('ALTER TABLE meetings ADD COLUMN city TEXT');
// //       await db.execute('ALTER TABLE meetings ADD COLUMN status TEXT');
// //       await db.execute('ALTER TABLE meetings ADD COLUMN cancelReason TEXT');
// //   }
// //
// //   // ================= USER METHODS =================
// //
// //   Future<int> insertUser(Map<String, dynamic> row) async {
// //     final db = await instance.database;
// //     return await db.insert('users', row);
// //   }
// //
// //   Future<List<Map<String, dynamic>>> getAllUsers() async {
// //     final db = await instance.database;
// //     return await db.query('users');
// //   }
// //
// //   Future<Map<String, dynamic>?> login(String email, String password) async {
// //     final db = await instance.database;
// //
// //     final result = await db.query(
// //       'users',
// //       where: 'email = ? AND password = ?',
// //       whereArgs: [email, password],
// //     );
// //
// //     return result.isNotEmpty ? result.first : null;
// //   }
// //
// //   Future<int> updateUser(Map<String, dynamic> row, int id) async {
// //     final db = await instance.database;
// //     return await db.update(
// //       'users',
// //       row,
// //       where: 'id = ?',
// //       whereArgs: [id],
// //     );
// //   }
// //
// //   Future<int> deleteUser(int id) async {
// //     final db = await instance.database;
// //     return await db.delete(
// //       'users',
// //       where: 'id = ?',
// //       whereArgs: [id],
// //     );
// //   }
// //
// //   Future<int> toggleFavorite(int id, bool value) async {
// //     final db = await instance.database;
// //     return await db.update(
// //       'users',
// //       {'isFavorite': value ? 1 : 0},
// //       where: 'id = ?',
// //       whereArgs: [id],
// //     );
// //   }
// //
// //   // ================= INTEREST METHODS =================
// //
// //   Future<int> sendInterest(Map<String, dynamic> row) async {
// //     final db = await instance.database;
// //     return await db.insert('interests', row);
// //   }
// //
// //   Future<List<Map<String, dynamic>>> getSentInterests(String email) async {
// //     final db = await instance.database;
// //
// //     return await db.query(
// //       'interests',
// //       where: 'sender = ?',
// //       whereArgs: [email],
// //     );
// //   }
// //
// //   Future<List<Map<String, dynamic>>> getReceivedInterests(String email) async {
// //     final db = await instance.database;
// //
// //     return await db.query(
// //       'interests',
// //       where: 'receiver = ?',
// //       whereArgs: [email],
// //     );
// //   }
// //
// //   Future<int> updateInterestStatus(int id, String status) async {
// //     final db = await instance.database;
// //
// //     return await db.update(
// //       'interests',
// //       {'status': status},
// //       where: 'id = ?',
// //       whereArgs: [id],
// //     );
// //   }
// //
// //   // ================= MEETING METHODS =================
// //
// //   Future<int> createMeeting(Map<String, dynamic> row) async {
// //     final db = await instance.database;
// //     return await db.insert('meetings', row);
// //   }
// //
// //   Future<List<Map<String, dynamic>>> getMeetings(String email) async {
// //     final db = await instance.database;
// //
// //     return await db.query(
// //       'meetings',
// //       where: 'user1 = ? OR user2 = ?',
// //       whereArgs: [email, email],
// //     );
// //   }
// //
// //   Future<int> updateMeeting(Map<String, dynamic> row, int id) async {
// //     final db = await instance.database;
// //
// //     return await db.update(
// //       'meetings',
// //       row,
// //       where: 'id = ?',
// //       whereArgs: [id],
// //     );
// //   }
// //
// //   Future<int> deleteMeeting(int id) async {
// //     final db = await instance.database;
// //     return await db.delete(
// //       'meetings',
// //       where: 'id = ?',
// //       whereArgs: [id],
// //     );
// //   }
// // }
//
// import 'package:sqflite/sqflite.dart';
// import 'package:path/path.dart';
//
// class DatabaseHelper {
//   static final DatabaseHelper instance = DatabaseHelper._init();
//   static Database? _database;
//
//   DatabaseHelper._init();
//
//   // Future<Database> get database async {
//   //   if (_database != null) return _database!;
//   //   _database = await _initDB('matrimony_app.db');
//   //   return _database!;
//   // }
//
//   Future<Database> get database async {
//     if (_database != null) return _database!;
//     _database = await _initDB('matrimony.db');
//     return _database!;
//   }
//
//   Future<Database> _initDB(String filePath) async {
//     final dbPath = await getDatabasesPath();
//     final path = join(dbPath, filePath);
//
//     return await openDatabase(
//       path,
//       version: 2, // 🔥 IMPORTANT UPDATED
//       onCreate: _createDB,
//       onUpgrade: _onUpgrade,
//     );
//   }
//
//   /// 🔥 CREATE TABLES
//   Future _createDB(Database db, int version) async {
//     await db.execute('''
//     CREATE TABLE users(
//       id INTEGER PRIMARY KEY AUTOINCREMENT,
//       name TEXT,
//       email TEXT UNIQUE,
//       password TEXT,
//       age INTEGER,
//       city TEXT,
//       bio TEXT,
//     )
//     ''');
//
//     await db.execute('''
//     CREATE TABLE interests(
//       id INTEGER PRIMARY KEY AUTOINCREMENT,
//       sender TEXT,
//       receiver TEXT,
//       status TEXT,
//       meetingFixed INTEGER DEFAULT 0
//     )
//     ''');
//
//     await db.execute('''
//     CREATE TABLE meetings(
//       id INTEGER PRIMARY KEY AUTOINCREMENT,
//       user1 TEXT,
//       user2 TEXT,
//       date TEXT,
//       city TEXT,
//       place TEXT,
//       status TEXT,
//       cancelReason TEXT
//     )
//     ''');
//
//     await db.execute('''
//     CREATE TABLE favourites (
//       id INTEGER PRIMARY KEY AUTOINCREMENT,
//       user_email TEXT,
//       fav_user_email TEXT
//     )
//     ''');
//   }
//
//   /// 🔥 HANDLE DATABASE UPDATE
//   Future _onUpgrade(Database db, int oldVersion, int newVersion) async {
//     if (oldVersion < 2) {
//       // await db.execute(
//       //   'ALTER TABLE users ADD COLUMN isFavorite INTEGER DEFAULT 0',
//       // );
//
//       await db.execute(
//         'ALTER TABLE interests ADD COLUMN meetingFixed INTEGER DEFAULT 0',
//       );
//
//       await db.execute('ALTER TABLE meetings ADD COLUMN city TEXT');
//       await db.execute('ALTER TABLE meetings ADD COLUMN status TEXT');
//       await db.execute('ALTER TABLE meetings ADD COLUMN cancelReason TEXT');
//     }
//   }
//
//   // ================= USER METHODS =================
//
//   Future<int> insertUser(Map<String, dynamic> row) async {
//     final db = await instance.database;
//     return await db.insert('users', row);
//   }
//
//   Future<List<Map<String, dynamic>>> getAllUsers() async {
//     final db = await instance.database;
//     return await db.query('users');
//   }
//
//   Future<Map<String, dynamic>?> login(String email, String password) async {
//     final db = await instance.database;
//
//     final result = await db.query(
//       'users',
//       where: 'email = ? AND password = ?',
//       whereArgs: [email, password],
//     );
//
//     return result.isNotEmpty ? result.first : null;
//   }
//
//   Future<int> updateUser(Map<String, dynamic> row, int id) async {
//     final db = await instance.database;
//     return await db.update('users', row, where: 'id = ?', whereArgs: [id]);
//   }
//
//   Future<int> deleteUser(int id) async {
//     final db = await instance.database;
//     return await db.delete('users', where: 'id = ?', whereArgs: [id]);
//   }
//
//   /// ⭐ Toggle favourite
//   Future<int> addFavourite(String userEmail, String favEmail) async {
//     final db = await instance.database;
//
//     return await db.insert('favourites', {
//       'user_email': userEmail,
//       'fav_user_email': favEmail,
//     });
//   }
//
//   Future<int> removeFavourite(String userEmail, String favEmail) async {
//     final db = await instance.database;
//
//     return await db.delete(
//       'favourites',
//       where: 'user_email = ? AND fav_user_email = ?',
//       whereArgs: [userEmail, favEmail],
//     );
//   }
//
//   Future<void> toggleFavourite(int id, int value) async {
//     final db = await instance.database;
//
//     await db.update(
//       'users',
//       {'isFavorite': value},
//       where: 'id = ?',
//       whereArgs: [id],
//     );
//   }
//
//   /// ⭐ Get favourite users
//   // Future<List<Map<String, dynamic>>> getFavouriteUsers(String email) async {
//   //   final db = await instance.database;
//   //
//   //   return await db.query('users', where: 'isFavorite = ?', whereArgs: [1]);
//   // }
//   Future<List<Map<String, dynamic>>> getFavouriteUsers(String email) async {
//     final db = await instance.database;
//
//     return await db.rawQuery('''
//     SELECT users.*
//     FROM users
//     INNER JOIN favourites
//     ON users.email = favourites.fav_user_email
//     WHERE favourites.user_email = ?
//   ''', [email]);
//   }
//
//   /// ⭐ Toggle Favorite
//   Future<int> toggleFavorite(int id, bool value) async {
//     final db = await instance.database;
//     return await db.update(
//       'users',
//       {'isFavorite': value ? 1 : 0},
//       where: 'id = ?',
//       whereArgs: [id],
//     );
//   }
//
//   /// 🔍 Search Users
//   Future<List<Map<String, dynamic>>> searchUsers(String keyword) async {
//     final db = await instance.database;
//
//     return await db.query(
//       'users',
//       where: 'name LIKE ? OR city LIKE ?',
//       whereArgs: ['%$keyword%', '%$keyword%'],
//     );
//   }
//
//   /// ⭐ Get Favorite Users
//   Future<List<Map<String, dynamic>>> getFavoriteUsers() async {
//     final db = await instance.database;
//
//     return await db.query('users', where: 'isFavorite = ?', whereArgs: [1]);
//   }
//
//   // ================= INTEREST METHODS =================
//
//   Future<List<Map<String, dynamic>>> getAllInterests() async {
//     final db = await instance.database;
//     return await db.query('interests');
//   }
//
//   Future<int> sendInterest(Map<String, dynamic> row) async {
//     final db = await instance.database;
//     return await db.insert('interests', row);
//   }
//
//   Future<List<Map<String, dynamic>>> getSentInterests(String email) async {
//     final db = await instance.database;
//
//     return await db.query('interests', where: 'sender = ?', whereArgs: [email]);
//   }
//
//   Future<List<Map<String, dynamic>>> getReceivedInterests(String email) async {
//     final db = await instance.database;
//
//     return await db.query(
//       'interests',
//       where: 'receiver = ?',
//       whereArgs: [email],
//     );
//   }
//
//   Future<int> updateInterestStatus(int id, String status) async {
//     final db = await instance.database;
//
//     return await db.update(
//       'interests',
//       {'status': status},
//       where: 'id = ?',
//       whereArgs: [id],
//     );
//   }
//
//   // ================= MEETING METHODS =================
//
//   Future<int> createMeeting(Map<String, dynamic> row) async {
//     final db = await instance.database;
//     return await db.insert('meetings', row);
//   }
//
//   Future<List<Map<String, dynamic>>> getMeetings(String email) async {
//     final db = await instance.database;
//
//     return await db.query(
//       'meetings',
//       where: 'user1 = ? OR user2 = ?',
//       whereArgs: [email, email],
//     );
//   }
//
//   Future<int> updateMeeting(Map<String, dynamic> row, int id) async {
//     final db = await instance.database;
//
//     return await db.update('meetings', row, where: 'id = ?', whereArgs: [id]);
//   }
//
//   Future<int> deleteMeeting(int id) async {
//     final db = await instance.database;
//     return await db.delete('meetings', where: 'id = ?', whereArgs: [id]);
//   }
// }


// // // // import 'package:sqflite/sqflite.dart';
// // // // import 'package:path/path.dart';
// // // //
// // // // class DatabaseHelper {
// // // //
// // // //   static final DatabaseHelper instance = DatabaseHelper._init();
// // // //   static Database? _database;
// // // //
// // // //   DatabaseHelper._init();
// // // //
// // // //   Future<Database> get database async {
// // // //
// // // //     if (_database != null) return _database!;
// // // //
// // // //     _database = await _initDB('matrimony.db');
// // // //     return _database!;
// // // //   }
// // // //
// // // //   Future<Database> _initDB(String filePath) async {
// // // //
// // // //     final dbPath = await getDatabasesPath();
// // // //     final path = join(dbPath, filePath);
// // // //
// // // //     return await openDatabase(
// // // //       path,
// // // //       version: 1,
// // // //       onCreate: _createDB,
// // // //     );
// // // //   }
// // // //
// // // //   Future _createDB(Database db, int version) async {
// // // //
// // // //     await db.execute('''
// // // //     CREATE TABLE users(
// // // //       id INTEGER PRIMARY KEY AUTOINCREMENT,
// // // //       name TEXT,
// // // //       email TEXT,
// // // //       password TEXT,
// // // //       age INTEGER,
// // // //       city TEXT,
// // // //       bio TEXT
// // // //     )
// // // //     ''');
// // // //
// // // //     await db.execute('''
// // // //     CREATE TABLE interests(
// // // //       id INTEGER PRIMARY KEY AUTOINCREMENT,
// // // //       sender TEXT,
// // // //       receiver TEXT,
// // // //       status TEXT
// // // //     )
// // // //     ''');
// // // //
// // // //     await db.execute('''
// // // //     CREATE TABLE meetings(
// // // //       id INTEGER PRIMARY KEY AUTOINCREMENT,
// // // //       user1 TEXT,
// // // //       user2 TEXT,
// // // //       date TEXT,
// // // //       place TEXT
// // // //     )
// // // //     ''');
// // // //   }
// // // // }
// // //
// // // import 'package:sqflite/sqflite.dart';
// // // import 'package:path/path.dart';
// // //
// // // class DatabaseHelper {
// // //
// // //   static final DatabaseHelper instance = DatabaseHelper._init();
// // //   static Database? _database;
// // //
// // //   DatabaseHelper._init();
// // //
// // //   Future<Database> get database async {
// // //     if (_database != null) return _database!;
// // //     _database = await _initDB('matrimony.db');
// // //     return _database!;
// // //   }
// // //
// // //   Future<Database> _initDB(String filePath) async {
// // //     final dbPath = await getDatabasesPath();
// // //     final path = join(dbPath, filePath);
// // //
// // //     return await openDatabase(
// // //       path,
// // //       version: 1,
// // //       onCreate: _createDB,
// // //     );
// // //   }
// // //
// // //   Future _createDB(Database db, int version) async {
// // //
// // //     await db.execute('''
// // //     CREATE TABLE users(
// // //       id INTEGER PRIMARY KEY AUTOINCREMENT,
// // //       name TEXT,
// // //       email TEXT UNIQUE,
// // //       password TEXT,
// // //       age INTEGER,
// // //       city TEXT,
// // //       bio TEXT
// // //     )
// // //     ''');
// // //
// // //     await db.execute('''
// // //     CREATE TABLE interests(
// // //       id INTEGER PRIMARY KEY AUTOINCREMENT,
// // //       sender TEXT,
// // //       receiver TEXT,
// // //       status TEXT
// // //     )
// // //     ''');
// // //
// // //     await db.execute('''
// // //     CREATE TABLE meetings(
// // //       id INTEGER PRIMARY KEY AUTOINCREMENT,
// // //       user1 TEXT,
// // //       user2 TEXT,
// // //       date TEXT,
// // //       place TEXT
// // //     )
// // //     ''');
// // //   }
// // //
// // //   // ================= USER METHODS =================
// // //
// // //   // INSERT USER (REGISTER)
// // //   Future<int> insertUser(Map<String, dynamic> row) async {
// // //     final db = await instance.database;
// // //     return await db.insert('users', row);
// // //   }
// // //
// // //   // GET ALL USERS
// // //   Future<List<Map<String, dynamic>>> getAllUsers() async {
// // //     final db = await instance.database;
// // //     return await db.query('users');
// // //   }
// // //
// // //   // LOGIN CHECK
// // //   Future<Map<String, dynamic>?> login(String email, String password) async {
// // //     final db = await instance.database;
// // //
// // //     final result = await db.query(
// // //       'users',
// // //       where: 'email = ? AND password = ?',
// // //       whereArgs: [email, password],
// // //     );
// // //
// // //     if (result.isNotEmpty) {
// // //       return result.first;
// // //     } else {
// // //       return null;
// // //     }
// // //   }
// // //
// // //   // UPDATE USER
// // //   Future<int> updateUser(Map<String, dynamic> row, int id) async {
// // //     final db = await instance.database;
// // //     return await db.update(
// // //       'users',
// // //       row,
// // //       where: 'id = ?',
// // //       whereArgs: [id],
// // //     );
// // //   }
// // //
// // //   // DELETE USER
// // //   Future<int> deleteUser(int id) async {
// // //     final db = await instance.database;
// // //     return await db.delete(
// // //       'users',
// // //       where: 'id = ?',
// // //       whereArgs: [id],
// // //     );
// // //   }
// // //
// // //   // ================= INTEREST METHODS =================
// // //
// // //   // SEND INTEREST
// // //   Future<int> sendInterest(Map<String, dynamic> row) async {
// // //     final db = await instance.database;
// // //     return await db.insert('interests', row);
// // //   }
// // //
// // //   // GET RECEIVED INTERESTS
// // //   Future<List<Map<String, dynamic>>> getReceivedInterests(String email) async {
// // //     final db = await instance.database;
// // //
// // //     return await db.query(
// // //       'interests',
// // //       where: 'receiver = ?',
// // //       whereArgs: [email],
// // //     );
// // //   }
// // //
// // //   // UPDATE INTEREST STATUS (accept/reject)
// // //   Future<int> updateInterestStatus(int id, String status) async {
// // //     final db = await instance.database;
// // //
// // //     return await db.update(
// // //       'interests',
// // //       {'status': status},
// // //       where: 'id = ?',
// // //       whereArgs: [id],
// // //     );
// // //   }
// // //
// // //   // ================= MEETING METHODS =================
// // //
// // //   // CREATE MEETING
// // //   Future<int> createMeeting(Map<String, dynamic> row) async {
// // //     final db = await instance.database;
// // //     return await db.insert('meetings', row);
// // //   }
// // //
// // //   // GET MEETINGS
// // //   Future<List<Map<String, dynamic>>> getMeetings(String email) async {
// // //     final db = await instance.database;
// // //
// // //     return await db.query(
// // //       'meetings',
// // //       where: 'user1 = ? OR user2 = ?',
// // //       whereArgs: [email, email],
// // //     );
// // //   }
// // //
// // //   // DELETE MEETING
// // //   Future<int> deleteMeeting(int id) async {
// // //     final db = await instance.database;
// // //     return await db.delete(
// // //       'meetings',
// // //       where: 'id = ?',
// // //       whereArgs: [id],
// // //     );
// // //   }
// // //
// // // }
// //
// // import 'package:sqflite/sqflite.dart';
// // import 'package:path/path.dart';
// //
// // class DatabaseHelper {
// //
// //   static final DatabaseHelper instance = DatabaseHelper._init();
// //   static Database? _database;
// //
// //   DatabaseHelper._init();
// //
// //   Future<Database> get database async {
// //     if (_database != null) return _database!;
// //     _database = await _initDB('matrimony.db');
// //     return _database!;
// //   }
// //
// //   Future<Database> _initDB(String filePath) async {
// //     final dbPath = await getDatabasesPath();
// //     final path = join(dbPath, filePath);
// //
// //     return await openDatabase(
// //       path,
// //       version: 1, // 🔥 version increase (IMPORTANT)
// //       onCreate: _createDB,
// //       onUpgrade: _onUpgrade,
// //     );
// //   }
// //
// //   /// 🔥 CREATE TABLES
// //   Future _createDB(Database db, int version) async {
// //
// //     await db.execute('''
// //     CREATE TABLE users(
// //   id INTEGER PRIMARY KEY AUTOINCREMENT,
// //   name TEXT,
// //   email TEXT UNIQUE,
// //   password TEXT,
// //   age INTEGER,
// //   city TEXT,
// //   bio TEXT,
// //   isFavorite INTEGER DEFAULT 0
// //     )
// //     ''');
// //
// //     await db.execute('''
// //     CREATE TABLE interests(
// //       id INTEGER PRIMARY KEY AUTOINCREMENT,
// //       sender TEXT,
// //       receiver TEXT,
// //       status TEXT,
// //       meetingFixed INTEGER DEFAULT 0
// //     )
// //     ''');
// //
// //     await db.execute('''
// //     CREATE TABLE meetings(
// //       id INTEGER PRIMARY KEY AUTOINCREMENT,
// //       user1 TEXT,
// //       user2 TEXT,
// //       date TEXT,
// //       city TEXT,
// //       place TEXT,
// //       status TEXT,
// //       cancelReason TEXT
// //     )
// //     ''');
// //   }
// //
// //   /// 🔥 HANDLE DATABASE UPDATE (VERY IMPORTANT)
// //   Future _onUpgrade(Database db, int oldVersion, int newVersion) async {
// //       await db.execute('ALTER TABLE interests ADD COLUMN meetingFixed INTEGER DEFAULT 0');
// //
// //       await db.execute('ALTER TABLE meetings ADD COLUMN city TEXT');
// //       await db.execute('ALTER TABLE meetings ADD COLUMN status TEXT');
// //       await db.execute('ALTER TABLE meetings ADD COLUMN cancelReason TEXT');
// //   }
// //
// //   // ================= USER METHODS =================
// //
// //   Future<int> insertUser(Map<String, dynamic> row) async {
// //     final db = await instance.database;
// //     return await db.insert('users', row);
// //   }
// //
// //   Future<List<Map<String, dynamic>>> getAllUsers() async {
// //     final db = await instance.database;
// //     return await db.query('users');
// //   }
// //
// //   Future<Map<String, dynamic>?> login(String email, String password) async {
// //     final db = await instance.database;
// //
// //     final result = await db.query(
// //       'users',
// //       where: 'email = ? AND password = ?',
// //       whereArgs: [email, password],
// //     );
// //
// //     return result.isNotEmpty ? result.first : null;
// //   }
// //
// //   Future<int> updateUser(Map<String, dynamic> row, int id) async {
// //     final db = await instance.database;
// //     return await db.update(
// //       'users',
// //       row,
// //       where: 'id = ?',
// //       whereArgs: [id],
// //     );
// //   }
// //
// //   Future<int> deleteUser(int id) async {
// //     final db = await instance.database;
// //     return await db.delete(
// //       'users',
// //       where: 'id = ?',
// //       whereArgs: [id],
// //     );
// //   }
// //
// //   Future<int> toggleFavorite(int id, bool value) async {
// //     final db = await instance.database;
// //     return await db.update(
// //       'users',
// //       {'isFavorite': value ? 1 : 0},
// //       where: 'id = ?',
// //       whereArgs: [id],
// //     );
// //   }
// //
// //   // ================= INTEREST METHODS =================
// //
// //   Future<int> sendInterest(Map<String, dynamic> row) async {
// //     final db = await instance.database;
// //     return await db.insert('interests', row);
// //   }
// //
// //   Future<List<Map<String, dynamic>>> getSentInterests(String email) async {
// //     final db = await instance.database;
// //
// //     return await db.query(
// //       'interests',
// //       where: 'sender = ?',
// //       whereArgs: [email],
// //     );
// //   }
// //
// //   Future<List<Map<String, dynamic>>> getReceivedInterests(String email) async {
// //     final db = await instance.database;
// //
// //     return await db.query(
// //       'interests',
// //       where: 'receiver = ?',
// //       whereArgs: [email],
// //     );
// //   }
// //
// //   Future<int> updateInterestStatus(int id, String status) async {
// //     final db = await instance.database;
// //
// //     return await db.update(
// //       'interests',
// //       {'status': status},
// //       where: 'id = ?',
// //       whereArgs: [id],
// //     );
// //   }
// //
// //   // ================= MEETING METHODS =================
// //
// //   Future<int> createMeeting(Map<String, dynamic> row) async {
// //     final db = await instance.database;
// //     return await db.insert('meetings', row);
// //   }
// //
// //   Future<List<Map<String, dynamic>>> getMeetings(String email) async {
// //     final db = await instance.database;
// //
// //     return await db.query(
// //       'meetings',
// //       where: 'user1 = ? OR user2 = ?',
// //       whereArgs: [email, email],
// //     );
// //   }
// //
// //   Future<int> updateMeeting(Map<String, dynamic> row, int id) async {
// //     final db = await instance.database;
// //
// //     return await db.update(
// //       'meetings',
// //       row,
// //       where: 'id = ?',
// //       whereArgs: [id],
// //     );
// //   }
// //
// //   Future<int> deleteMeeting(int id) async {
// //     final db = await instance.database;
// //     return await db.delete(
// //       'meetings',
// //       where: 'id = ?',
// //       whereArgs: [id],
// //     );
// //   }
// // }
//
// import 'package:sqflite/sqflite.dart';
// import 'package:path/path.dart';
//
// class DatabaseHelper {
//   static final DatabaseHelper instance = DatabaseHelper._init();
//   static Database? _database;
//
//   DatabaseHelper._init();
//
//   Future<Database> get database async {
//     if (_database != null) return _database!;
//     _database = await _initDB('matrimony.db');
//     return _database!;
//   }
//
//   Future<Database> _initDB(String filePath) async {
//     final dbPath = await getDatabasesPath();
//     final path = join(dbPath, filePath);
//
//     return await openDatabase(
//       path,
//       version: 2, // 🔥 IMPORTANT UPDATED
//       onCreate: _createDB,
//       onUpgrade: _onUpgrade,
//     );
//   }
//
//   /// 🔥 CREATE TABLES
//   Future _createDB(Database db, int version) async {
//     await db.execute('''
//     CREATE TABLE users(
//       id INTEGER PRIMARY KEY AUTOINCREMENT,
//       name TEXT,
//       email TEXT UNIQUE,
//       password TEXT,
//       age INTEGER,
//       city TEXT,
//       bio TEXT,
//       isFavorite INTEGER DEFAULT 0
//     )
//     ''');
//
//     await db.execute('''
//     CREATE TABLE interests(
//       id INTEGER PRIMARY KEY AUTOINCREMENT,
//       sender TEXT,
//       receiver TEXT,
//       status TEXT,
//       meetingFixed INTEGER DEFAULT 0
//     )
//     ''');
//
//     await db.execute('''
//     CREATE TABLE meetings(
//       id INTEGER PRIMARY KEY AUTOINCREMENT,
//       user1 TEXT,
//       user2 TEXT,
//       date TEXT,
//       city TEXT,
//       place TEXT,
//       status TEXT,
//       cancelReason TEXT
//     )
//     ''');
//
//     await db.execute('''
//     CREATE TABLE favourites (
//       id INTEGER PRIMARY KEY AUTOINCREMENT,
//       user_email TEXT,
//       fav_user_email TEXT
//     )
//     ''');
//   }
//
//   /// 🔥 HANDLE DATABASE UPDATE
//   Future _onUpgrade(Database db, int oldVersion, int newVersion) async {
//     if (oldVersion < 2) {
//       await db.execute(
//         'ALTER TABLE users ADD COLUMN isFavorite INTEGER DEFAULT 0',
//       );
//
//       await db.execute(
//         'ALTER TABLE interests ADD COLUMN meetingFixed INTEGER DEFAULT 0',
//       );
//
//       await db.execute('ALTER TABLE meetings ADD COLUMN city TEXT');
//       await db.execute('ALTER TABLE meetings ADD COLUMN status TEXT');
//       await db.execute('ALTER TABLE meetings ADD COLUMN cancelReason TEXT');
//     }
//   }
//
//   // ================= USER METHODS =================
//
//   Future<int> insertUser(Map<String, dynamic> row) async {
//     final db = await instance.database;
//     return await db.insert('users', row);
//   }
//
//   Future<List<Map<String, dynamic>>> getAllUsers() async {
//     final db = await instance.database;
//     return await db.query('users');
//   }
//
//   Future<Map<String, dynamic>?> login(String email, String password) async {
//     final db = await instance.database;
//
//     final result = await db.query(
//       'users',
//       where: 'email = ? AND password = ?',
//       whereArgs: [email, password],
//     );
//
//     return result.isNotEmpty ? result.first : null;
//   }
//
//   Future<int> updateUser(Map<String, dynamic> row, int id) async {
//     final db = await instance.database;
//     return await db.update('users', row, where: 'id = ?', whereArgs: [id]);
//   }
//
//   Future<int> deleteUser(int id) async {
//     final db = await instance.database;
//     return await db.delete('users', where: 'id = ?', whereArgs: [id]);
//   }
//
//   /// ⭐ Toggle favourite
//   Future<int> addFavourite(String userEmail, String favEmail) async {
//     final db = await instance.database;
//
//     return await db.insert('favourites', {
//       'user_email': userEmail,
//       'fav_user_email': favEmail,
//     });
//   }
//
//   Future<int> removeFavourite(String userEmail, String favEmail) async {
//     final db = await instance.database;
//
//     return await db.delete(
//       'favourites',
//       where: 'user_email = ? AND fav_user_email = ?',
//       whereArgs: [userEmail, favEmail],
//     );
//   }
//
//   Future<void> toggleFavourite(int id, int value) async {
//     final db = await instance.database;
//
//     await db.update(
//       'users',
//       {'isFavorite': value},
//       where: 'id = ?',
//       whereArgs: [id],
//     );
//   }
//
//   /// ⭐ Get favourite users
//   Future<List<Map<String, dynamic>>> getFavouriteUsers(String email) async {
//     final db = await instance.database;
//
//     return await db.query('users', where: 'isFavorite = ?', whereArgs: [1]);
//   }
//
//   /// ⭐ Toggle Favorite
//   Future<int> toggleFavorite(int id, bool value) async {
//     final db = await instance.database;
//     return await db.update(
//       'users',
//       {'isFavorite': value ? 1 : 0},
//       where: 'id = ?',
//       whereArgs: [id],
//     );
//   }
//
//   /// 🔍 Search Users
//   Future<List<Map<String, dynamic>>> searchUsers(String keyword) async {
//     final db = await instance.database;
//
//     return await db.query(
//       'users',
//       where: 'name LIKE ? OR city LIKE ?',
//       whereArgs: ['%$keyword%', '%$keyword%'],
//     );
//   }
//
//   /// ⭐ Get Favorite Users
//   Future<List<Map<String, dynamic>>> getFavoriteUsers() async {
//     final db = await instance.database;
//
//     return await db.query('users', where: 'isFavorite = ?', whereArgs: [1]);
//   }
//
//   // ================= INTEREST METHODS =================
//
//   Future<List<Map<String, dynamic>>> getAllInterests() async {
//     final db = await instance.database;
//     return await db.query('interests');
//   }
//
//   Future<int> sendInterest(Map<String, dynamic> row) async {
//     final db = await instance.database;
//     return await db.insert('interests', row);
//   }
//
//   Future<List<Map<String, dynamic>>> getSentInterests(String email) async {
//     final db = await instance.database;
//
//     return await db.query('interests', where: 'sender = ?', whereArgs: [email]);
//   }
//
//   Future<List<Map<String, dynamic>>> getReceivedInterests(String email) async {
//     final db = await instance.database;
//
//     return await db.query(
//       'interests',
//       where: 'receiver = ?',
//       whereArgs: [email],
//     );
//   }
//
//   Future<int> updateInterestStatus(int id, String status) async {
//     final db = await instance.database;
//
//     return await db.update(
//       'interests',
//       {'status': status},
//       where: 'id = ?',
//       whereArgs: [id],
//     );
//   }
//
//   // ================= MEETING METHODS =================
//
//   Future<int> createMeeting(Map<String, dynamic> row) async {
//     final db = await instance.database;
//     return await db.insert('meetings', row);
//   }
//
//   Future<List<Map<String, dynamic>>> getMeetings(String email) async {
//     final db = await instance.database;
//
//     return await db.query(
//       'meetings',
//       where: 'user1 = ? OR user2 = ?',
//       whereArgs: [email, email],
//     );
//   }
//
//   Future<int> updateMeeting(Map<String, dynamic> row, int id) async {
//     final db = await instance.database;
//
//     return await db.update('meetings', row, where: 'id = ?', whereArgs: [id]);
//   }
//
//   Future<int> deleteMeeting(int id) async {
//     final db = await instance.database;
//     return await db.delete('meetings', where: 'id = ?', whereArgs: [id]);
//   }
// }


// // // import 'package:sqflite/sqflite.dart';
// // // import 'package:path/path.dart';
// // //
// // // class DatabaseHelper {
// // //
// // //   static final DatabaseHelper instance = DatabaseHelper._init();
// // //   static Database? _database;
// // //
// // //   DatabaseHelper._init();
// // //
// // //   Future<Database> get database async {
// // //
// // //     if (_database != null) return _database!;
// // //
// // //     _database = await _initDB('matrimony.db');
// // //     return _database!;
// // //   }
// // //
// // //   Future<Database> _initDB(String filePath) async {
// // //
// // //     final dbPath = await getDatabasesPath();
// // //     final path = join(dbPath, filePath);
// // //
// // //     return await openDatabase(
// // //       path,
// // //       version: 1,
// // //       onCreate: _createDB,
// // //     );
// // //   }
// // //
// // //   Future _createDB(Database db, int version) async {
// // //
// // //     await db.execute('''
// // //     CREATE TABLE users(
// // //       id INTEGER PRIMARY KEY AUTOINCREMENT,
// // //       name TEXT,
// // //       email TEXT,
// // //       password TEXT,
// // //       age INTEGER,
// // //       city TEXT,
// // //       bio TEXT
// // //     )
// // //     ''');
// // //
// // //     await db.execute('''
// // //     CREATE TABLE interests(
// // //       id INTEGER PRIMARY KEY AUTOINCREMENT,
// // //       sender TEXT,
// // //       receiver TEXT,
// // //       status TEXT
// // //     )
// // //     ''');
// // //
// // //     await db.execute('''
// // //     CREATE TABLE meetings(
// // //       id INTEGER PRIMARY KEY AUTOINCREMENT,
// // //       user1 TEXT,
// // //       user2 TEXT,
// // //       date TEXT,
// // //       place TEXT
// // //     )
// // //     ''');
// // //   }
// // // }
// //
// // import 'package:sqflite/sqflite.dart';
// // import 'package:path/path.dart';
// //
// // class DatabaseHelper {
// //
// //   static final DatabaseHelper instance = DatabaseHelper._init();
// //   static Database? _database;
// //
// //   DatabaseHelper._init();
// //
// //   Future<Database> get database async {
// //     if (_database != null) return _database!;
// //     _database = await _initDB('matrimony.db');
// //     return _database!;
// //   }
// //
// //   Future<Database> _initDB(String filePath) async {
// //     final dbPath = await getDatabasesPath();
// //     final path = join(dbPath, filePath);
// //
// //     return await openDatabase(
// //       path,
// //       version: 1,
// //       onCreate: _createDB,
// //     );
// //   }
// //
// //   Future _createDB(Database db, int version) async {
// //
// //     await db.execute('''
// //     CREATE TABLE users(
// //       id INTEGER PRIMARY KEY AUTOINCREMENT,
// //       name TEXT,
// //       email TEXT UNIQUE,
// //       password TEXT,
// //       age INTEGER,
// //       city TEXT,
// //       bio TEXT
// //     )
// //     ''');
// //
// //     await db.execute('''
// //     CREATE TABLE interests(
// //       id INTEGER PRIMARY KEY AUTOINCREMENT,
// //       sender TEXT,
// //       receiver TEXT,
// //       status TEXT
// //     )
// //     ''');
// //
// //     await db.execute('''
// //     CREATE TABLE meetings(
// //       id INTEGER PRIMARY KEY AUTOINCREMENT,
// //       user1 TEXT,
// //       user2 TEXT,
// //       date TEXT,
// //       place TEXT
// //     )
// //     ''');
// //   }
// //
// //   // ================= USER METHODS =================
// //
// //   // INSERT USER (REGISTER)
// //   Future<int> insertUser(Map<String, dynamic> row) async {
// //     final db = await instance.database;
// //     return await db.insert('users', row);
// //   }
// //
// //   // GET ALL USERS
// //   Future<List<Map<String, dynamic>>> getAllUsers() async {
// //     final db = await instance.database;
// //     return await db.query('users');
// //   }
// //
// //   // LOGIN CHECK
// //   Future<Map<String, dynamic>?> login(String email, String password) async {
// //     final db = await instance.database;
// //
// //     final result = await db.query(
// //       'users',
// //       where: 'email = ? AND password = ?',
// //       whereArgs: [email, password],
// //     );
// //
// //     if (result.isNotEmpty) {
// //       return result.first;
// //     } else {
// //       return null;
// //     }
// //   }
// //
// //   // UPDATE USER
// //   Future<int> updateUser(Map<String, dynamic> row, int id) async {
// //     final db = await instance.database;
// //     return await db.update(
// //       'users',
// //       row,
// //       where: 'id = ?',
// //       whereArgs: [id],
// //     );
// //   }
// //
// //   // DELETE USER
// //   Future<int> deleteUser(int id) async {
// //     final db = await instance.database;
// //     return await db.delete(
// //       'users',
// //       where: 'id = ?',
// //       whereArgs: [id],
// //     );
// //   }
// //
// //   // ================= INTEREST METHODS =================
// //
// //   // SEND INTEREST
// //   Future<int> sendInterest(Map<String, dynamic> row) async {
// //     final db = await instance.database;
// //     return await db.insert('interests', row);
// //   }
// //
// //   // GET RECEIVED INTERESTS
// //   Future<List<Map<String, dynamic>>> getReceivedInterests(String email) async {
// //     final db = await instance.database;
// //
// //     return await db.query(
// //       'interests',
// //       where: 'receiver = ?',
// //       whereArgs: [email],
// //     );
// //   }
// //
// //   // UPDATE INTEREST STATUS (accept/reject)
// //   Future<int> updateInterestStatus(int id, String status) async {
// //     final db = await instance.database;
// //
// //     return await db.update(
// //       'interests',
// //       {'status': status},
// //       where: 'id = ?',
// //       whereArgs: [id],
// //     );
// //   }
// //
// //   // ================= MEETING METHODS =================
// //
// //   // CREATE MEETING
// //   Future<int> createMeeting(Map<String, dynamic> row) async {
// //     final db = await instance.database;
// //     return await db.insert('meetings', row);
// //   }
// //
// //   // GET MEETINGS
// //   Future<List<Map<String, dynamic>>> getMeetings(String email) async {
// //     final db = await instance.database;
// //
// //     return await db.query(
// //       'meetings',
// //       where: 'user1 = ? OR user2 = ?',
// //       whereArgs: [email, email],
// //     );
// //   }
// //
// //   // DELETE MEETING
// //   Future<int> deleteMeeting(int id) async {
// //     final db = await instance.database;
// //     return await db.delete(
// //       'meetings',
// //       where: 'id = ?',
// //       whereArgs: [id],
// //     );
// //   }
// //
// // }
//
// import 'package:sqflite/sqflite.dart';
// import 'package:path/path.dart';
//
// class DatabaseHelper {
//
//   static final DatabaseHelper instance = DatabaseHelper._init();
//   static Database? _database;
//
//   DatabaseHelper._init();
//
//   Future<Database> get database async {
//     if (_database != null) return _database!;
//     _database = await _initDB('matrimony.db');
//     return _database!;
//   }
//
//   Future<Database> _initDB(String filePath) async {
//     final dbPath = await getDatabasesPath();
//     final path = join(dbPath, filePath);
//
//     return await openDatabase(
//       path,
//       version: 1, // 🔥 version increase (IMPORTANT)
//       onCreate: _createDB,
//       onUpgrade: _onUpgrade,
//     );
//   }
//
//   /// 🔥 CREATE TABLES
//   Future _createDB(Database db, int version) async {
//
//     await db.execute('''
//     CREATE TABLE users(
//   id INTEGER PRIMARY KEY AUTOINCREMENT,
//   name TEXT,
//   email TEXT UNIQUE,
//   password TEXT,
//   age INTEGER,
//   city TEXT,
//   bio TEXT,
//   isFavorite INTEGER DEFAULT 0
//     )
//     ''');
//
//     await db.execute('''
//     CREATE TABLE interests(
//       id INTEGER PRIMARY KEY AUTOINCREMENT,
//       sender TEXT,
//       receiver TEXT,
//       status TEXT,
//       meetingFixed INTEGER DEFAULT 0
//     )
//     ''');
//
//     await db.execute('''
//     CREATE TABLE meetings(
//       id INTEGER PRIMARY KEY AUTOINCREMENT,
//       user1 TEXT,
//       user2 TEXT,
//       date TEXT,
//       city TEXT,
//       place TEXT,
//       status TEXT,
//       cancelReason TEXT
//     )
//     ''');
//   }
//
//   /// 🔥 HANDLE DATABASE UPDATE (VERY IMPORTANT)
//   Future _onUpgrade(Database db, int oldVersion, int newVersion) async {
//       await db.execute('ALTER TABLE interests ADD COLUMN meetingFixed INTEGER DEFAULT 0');
//
//       await db.execute('ALTER TABLE meetings ADD COLUMN city TEXT');
//       await db.execute('ALTER TABLE meetings ADD COLUMN status TEXT');
//       await db.execute('ALTER TABLE meetings ADD COLUMN cancelReason TEXT');
//   }
//
//   // ================= USER METHODS =================
//
//   Future<int> insertUser(Map<String, dynamic> row) async {
//     final db = await instance.database;
//     return await db.insert('users', row);
//   }
//
//   Future<List<Map<String, dynamic>>> getAllUsers() async {
//     final db = await instance.database;
//     return await db.query('users');
//   }
//
//   Future<Map<String, dynamic>?> login(String email, String password) async {
//     final db = await instance.database;
//
//     final result = await db.query(
//       'users',
//       where: 'email = ? AND password = ?',
//       whereArgs: [email, password],
//     );
//
//     return result.isNotEmpty ? result.first : null;
//   }
//
//   Future<int> updateUser(Map<String, dynamic> row, int id) async {
//     final db = await instance.database;
//     return await db.update(
//       'users',
//       row,
//       where: 'id = ?',
//       whereArgs: [id],
//     );
//   }
//
//   Future<int> deleteUser(int id) async {
//     final db = await instance.database;
//     return await db.delete(
//       'users',
//       where: 'id = ?',
//       whereArgs: [id],
//     );
//   }
//
//   Future<int> toggleFavorite(int id, bool value) async {
//     final db = await instance.database;
//     return await db.update(
//       'users',
//       {'isFavorite': value ? 1 : 0},
//       where: 'id = ?',
//       whereArgs: [id],
//     );
//   }
//
//   // ================= INTEREST METHODS =================
//
//   Future<int> sendInterest(Map<String, dynamic> row) async {
//     final db = await instance.database;
//     return await db.insert('interests', row);
//   }
//
//   Future<List<Map<String, dynamic>>> getSentInterests(String email) async {
//     final db = await instance.database;
//
//     return await db.query(
//       'interests',
//       where: 'sender = ?',
//       whereArgs: [email],
//     );
//   }
//
//   Future<List<Map<String, dynamic>>> getReceivedInterests(String email) async {
//     final db = await instance.database;
//
//     return await db.query(
//       'interests',
//       where: 'receiver = ?',
//       whereArgs: [email],
//     );
//   }
//
//   Future<int> updateInterestStatus(int id, String status) async {
//     final db = await instance.database;
//
//     return await db.update(
//       'interests',
//       {'status': status},
//       where: 'id = ?',
//       whereArgs: [id],
//     );
//   }
//
//   // ================= MEETING METHODS =================
//
//   Future<int> createMeeting(Map<String, dynamic> row) async {
//     final db = await instance.database;
//     return await db.insert('meetings', row);
//   }
//
//   Future<List<Map<String, dynamic>>> getMeetings(String email) async {
//     final db = await instance.database;
//
//     return await db.query(
//       'meetings',
//       where: 'user1 = ? OR user2 = ?',
//       whereArgs: [email, email],
//     );
//   }
//
//   Future<int> updateMeeting(Map<String, dynamic> row, int id) async {
//     final db = await instance.database;
//
//     return await db.update(
//       'meetings',
//       row,
//       where: 'id = ?',
//       whereArgs: [id],
//     );
//   }
//
//   Future<int> deleteMeeting(int id) async {
//     final db = await instance.database;
//     return await db.delete(
//       'meetings',
//       where: 'id = ?',
//       whereArgs: [id],
//     );
//   }
// }

import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  // Future<Database> get database async {
  //   if (_database != null) return _database!;
  //   _database = await _initDB('matrimony_app.db');
  //   return _database!;
  // }

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('matrimony.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 2, // 🔥 IMPORTANT UPDATED
      onCreate: _createDB,
      onUpgrade: _onUpgrade,
    );
  }

  /// 🔥 CREATE TABLES
  Future _createDB(Database db, int version) async {
    await db.execute('''
    CREATE TABLE users(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      name TEXT,
      email TEXT UNIQUE,
      password TEXT,
      age INTEGER,
      city TEXT,
      bio TEXT,
    )
    ''');

    await db.execute('''
    CREATE TABLE interests(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      sender TEXT,
      receiver TEXT,
      status TEXT,
      meetingFixed INTEGER DEFAULT 0
    )
    ''');

    await db.execute('''
    CREATE TABLE meetings(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      user1 TEXT,
      user2 TEXT,
      date TEXT,
      city TEXT,
      place TEXT,
      status TEXT,
      cancelReason TEXT
    )
    ''');

    await db.execute('''
    CREATE TABLE favourites (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      user_email TEXT,
      fav_user_email TEXT
    )
    ''');
  }

  /// 🔥 HANDLE DATABASE UPDATE
  Future _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      // await db.execute(
      //   'ALTER TABLE users ADD COLUMN isFavorite INTEGER DEFAULT 0',
      // );

      await db.execute(
        'ALTER TABLE interests ADD COLUMN meetingFixed INTEGER DEFAULT 0',
      );

      await db.execute('ALTER TABLE meetings ADD COLUMN city TEXT');
      await db.execute('ALTER TABLE meetings ADD COLUMN status TEXT');
      await db.execute('ALTER TABLE meetings ADD COLUMN cancelReason TEXT');
    }
  }

  // ================= USER METHODS =================

  Future<int> insertUser(Map<String, dynamic> row) async {
    final db = await instance.database;
    return await db.insert('users', row);
  }

  Future<List<Map<String, dynamic>>> getAllUsers() async {
    final db = await instance.database;
    return await db.query('users');
  }

  Future<Map<String, dynamic>?> login(String email, String password) async {
    final db = await instance.database;

    final result = await db.query(
      'users',
      where: 'email = ? AND password = ?',
      whereArgs: [email, password],
    );

    return result.isNotEmpty ? result.first : null;
  }

  Future<int> updateUser(Map<String, dynamic> row, int id) async {
    final db = await instance.database;
    return await db.update('users', row, where: 'id = ?', whereArgs: [id]);
  }

  Future<int> deleteUser(int id) async {
    final db = await instance.database;
    return await db.delete('users', where: 'id = ?', whereArgs: [id]);
  }

  /// ⭐ Toggle favourite
  Future<int> addFavourite(String userEmail, String favEmail) async {
    final db = await instance.database;

    return await db.insert('favourites', {
      'user_email': userEmail,
      'fav_user_email': favEmail,
    });
  }

  Future<int> removeFavourite(String userEmail, String favEmail) async {
    final db = await instance.database;

    return await db.delete(
      'favourites',
      where: 'user_email = ? AND fav_user_email = ?',
      whereArgs: [userEmail, favEmail],
    );
  }

  Future<void> toggleFavourite(int id, int value) async {
    final db = await instance.database;

    await db.update(
      'users',
      {'isFavorite': value},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  /// ⭐ Get favourite users
  // Future<List<Map<String, dynamic>>> getFavouriteUsers(String email) async {
  //   final db = await instance.database;
  //
  //   return await db.query('users', where: 'isFavorite = ?', whereArgs: [1]);
  // }
  Future<List<Map<String, dynamic>>> getFavouriteUsers(String email) async {
    final db = await instance.database;

    return await db.rawQuery('''
    SELECT users.*
    FROM users
    INNER JOIN favourites
    ON users.email = favourites.fav_user_email
    WHERE favourites.user_email = ?
  ''', [email]);
  }

  /// ⭐ Toggle Favorite
  Future<int> toggleFavorite(int id, bool value) async {
    final db = await instance.database;
    return await db.update(
      'users',
      {'isFavorite': value ? 1 : 0},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  /// 🔍 Search Users
  Future<List<Map<String, dynamic>>> searchUsers(String keyword) async {
    final db = await instance.database;

    return await db.query(
      'users',
      where: 'name LIKE ? OR city LIKE ?',
      whereArgs: ['%$keyword%', '%$keyword%'],
    );
  }

  /// ⭐ Get Favorite Users
  Future<List<Map<String, dynamic>>> getFavoriteUsers() async {
    final db = await instance.database;

    return await db.query('users', where: 'isFavorite = ?', whereArgs: [1]);
  }

  // ================= INTEREST METHODS =================

  Future<List<Map<String, dynamic>>> getAllInterests() async {
    final db = await instance.database;
    return await db.query('interests');
  }

  Future<int> sendInterest(Map<String, dynamic> row) async {
    final db = await instance.database;
    return await db.insert('interests', row);
  }

  Future<List<Map<String, dynamic>>> getSentInterests(String email) async {
    final db = await instance.database;

    return await db.query('interests', where: 'sender = ?', whereArgs: [email]);
  }

  Future<List<Map<String, dynamic>>> getReceivedInterests(String email) async {
    final db = await instance.database;

    return await db.query(
      'interests',
      where: 'receiver = ?',
      whereArgs: [email],
    );
  }

  Future<int> updateInterestStatus(int id, String status) async {
    final db = await instance.database;

    return await db.update(
      'interests',
      {'status': status},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // ================= MEETING METHODS =================

  Future<int> createMeeting(Map<String, dynamic> row) async {
    final db = await instance.database;
    return await db.insert('meetings', row);
  }

  Future<List<Map<String, dynamic>>> getMeetings(String email) async {
    final db = await instance.database;

    return await db.query(
      'meetings',
      where: 'user1 = ? OR user2 = ?',
      whereArgs: [email, email],
    );
  }

  Future<int> updateMeeting(Map<String, dynamic> row, int id) async {
    final db = await instance.database;

    return await db.update('meetings', row, where: 'id = ?', whereArgs: [id]);
  }

  Future<int> deleteMeeting(int id) async {
    final db = await instance.database;
    return await db.delete('meetings', where: 'id = ?', whereArgs: [id]);
  }
}
