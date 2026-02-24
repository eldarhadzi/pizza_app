import 'dart:developer';
import 'package:rxdart/rxdart.dart';
import 'package:user_repository/user_repository.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseUserRepo implements UserRepository {
  final FirebaseAuth _firebaseAuth;
  final usersCollections = FirebaseFirestore.instance.collection('users');

  FirebaseUserRepo({
    FirebaseAuth? firebaseAuth,
    }) : _firebaseAuth = firebaseAuth ?? FirebaseAuth.instance;


  @override
  Stream<myUser> get user {
    return _firebaseAuth.authStateChanges().flatMap((firebaseUser) async* {
      if (firebaseUser == null) {
        yield myUser.empty;
      } else {
        yield await usersCollections
          .doc(firebaseUser.uid)
          .get()
          .then((value) => myUser.fromEntity(myUserEntity.fromDocument(value.data()!)));
      }
    });
  }

  @override
  Future<void> logOut() async{
    await _firebaseAuth.signOut();
  }

  @override
  Future<void> setUserData(myUser user) async {
    try {
      await usersCollections
        .doc(user.userId)
        .set(user.toEntity().toDocument());
    } catch (e) {
      log(e.toString());
      rethrow;
    }
  }

  @override
  Future<void> signIn(String username, String password) async {
    try {
      await _firebaseAuth.signInWithEmailAndPassword(email: username, password: password);
    } catch (e) {
      log(e.toString());
      rethrow;
    }
  }

  @override
  Future<myUser> signUp(myUser myUser, String password) async {
    try {
      UserCredential user= await _firebaseAuth.createUserWithEmailAndPassword(
        email: myUser.email, 
        password: password
      );

      myUser.userId = user.user!.uid;

      return myUser;
      
    } catch (e) {
      log(e.toString());
      rethrow;
    }
  }
   
}