import '../dao/user_dao.dart';
import '../models/user.dart';

class UserRepository {
  final UserDao _userDao = UserDao();

  // register a new user
  Future<String> register(String name, String email, String password) async {
    // make sure no one else is using this email
    final exists = await _userDao.emailExists(email);
    if (exists) {
      return "Email already exists";
    }

    final user = User(
      name: name,
      email: email,
      password: password,
    );

    await _userDao.insertUser(user);
    return "success";
  }

  // login user with email and password
  Future<User?> login(String email, String password) async {
    // basic validation before hitting the database
    if (email.isEmpty || password.isEmpty) {
      return null;
    }

    return await _userDao.getUser(email, password);
  }

  // update user info name, email, etc
  Future<int> updateUser(User user) async {
    return await _userDao.updateUser(user);
  }

  // delete user account
  Future<int> deleteUser(int id) async {
    return await _userDao.deleteUser(id);
  }
}