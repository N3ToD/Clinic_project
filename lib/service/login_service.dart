import '../helpers/user_info.dart';

class LoginService {
  Future<bool> login(String username, String password) async {
    if (username == 'admin' && password == 'admin') {
      await UserInfo().setToken('dummy_token');
      await UserInfo().setUserID('1');
      await UserInfo().setUsername(username);
      isLogin = true;
    }
}