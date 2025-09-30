import 'package:shared_preferences/shared_preferences.dart';

class ShrHelper {
  static final ShrHelper shrHelper = ShrHelper._();

  ShrHelper._();

  Future<Map<String, dynamic>> setUserData(
      {required String token,
      required String user_name,
      required String email,
      required String user_id}) async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    await sharedPreferences.setString("token", token);
    await sharedPreferences.setString("user_name", user_name);
    await sharedPreferences.setString("email", email);
    await sharedPreferences.setString("user_id", user_id);

    return {"token": token, "user_name": user_name, "email": email, "user_id": user_id};
  }

  Future<Map<String, dynamic>> getUserData() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    String? token = sharedPreferences.getString("token");
    String? user_name = sharedPreferences.getString("user_name");
    String? email = sharedPreferences.getString("email");
    String? user_id = sharedPreferences.getString("user_id");
    return {"token": token, "user_name": user_name, "email": email, "user_id": user_id};
  }

  Future<void> removeData() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    await sharedPreferences.clear();
  }
}
