abstract class Auth {
  void login(); // abstract
  void logout(); // abstract
  void signout() {
    // non abstract
  }
}

class UserAuth extends Auth {
  @override
  void login() {
    // TODO: implement login
  }

  @override
  void logout() {
    // TODO: implement logout
  }
}
