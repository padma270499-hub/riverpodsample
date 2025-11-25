class User {
  int userId = 0;
  String userName = 'aravind';
  User(); // default construtor
}

class User2 {
  int userId = 0;
  String userName = 'aravind';
  User2(this.userId, this.userName); //Parameterized Constructor
}

class User3 {
  int userId = 0;
  String userName = 'aravind';
  User3.guest() {
    userName = "Guest"; //Named Constructor
    userId = 0;
  }
}

class Database {
  static Database? _instance;

  factory Database() {
    _instance ??= Database.internal(); // Factory Constructor
    return _instance!;
  }

  Database.internal();
}
