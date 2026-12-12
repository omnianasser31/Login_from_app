/// تخزين بسيط في الذاكرة لبيانات اللي سجّل (للتاسك بس).
class AuthService {
  static String? name;
  static String? email;
  static String? phone;
  static String? _password;

  static bool get hasUser => email != null && _password != null;

  static void register({
    required String userName,
    required String userEmail,
    required String userPhone,
    required String userPassword,
  }) {
    name = userName;
    email = userEmail.toLowerCase();
    phone = userPhone;
    _password = userPassword;
  }

  static bool login(String inputEmail, String inputPassword) {
    return hasUser &&
        email == inputEmail.toLowerCase() &&
        _password == inputPassword;
  }
}
