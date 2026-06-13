import '../dao/user_dao.dart';
import '../models/user.dart';

class UserRepository {
  final UserDao _userDao = UserDao();

  // Register new user
  Future<String> register(String name, String email, String password) async {
    // Check if email already exists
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

  // Login user
  Future<User?> login(String email, String password) async {
    // Basic validation
    if (email.isEmpty || password.isEmpty) {
      return null;
    }

    return await _userDao.getUser(email, password);
  }

  // Update user info
  Future<int> updateUser(User user) async {
    return await _userDao.updateUser(user);
  }

  // Delete user
  Future<int> deleteUser(int id) async {
    return await _userDao.deleteUser(id);
  }
}