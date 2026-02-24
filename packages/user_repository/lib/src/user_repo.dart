import 'package:user_repository/src/models/models.dart';

abstract class UserRepository {
  Stream<myUser> get user;

  Future<myUser> signUp(myUser myUser, String password);

  Future<void> setUserData(myUser user);

  Future<void> signIn(String username, String password);

  Future<void> logOut();
}