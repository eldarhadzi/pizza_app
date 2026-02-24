import '../entities/user_entity.dart';

class myUser {
  String userId;
  String email;
  String name;
  bool hasActiveCart;

  myUser({
    required this.userId, 
    required this.email, 
    required this.name, 
    required this.hasActiveCart,
    });

  static myUser empty = myUser(
    userId: '', 
    email: '', 
    name: '', 
    hasActiveCart: false
  );

  myUserEntity toEntity() {
    return myUserEntity(
      userId: userId,
      email: email,
      name: name,
      hasActiveCart: hasActiveCart,
    );
  }

  static myUser fromEntity(myUserEntity entity) {
    return myUser(
      userId: entity.userId,
      email: entity.email,
      name: entity.name,
      hasActiveCart: entity.hasActiveCart,
    );
}

@override
  String toString() {
    return 'myUser{userId: $userId, email: $email, name: $name, hasActiveCart: $hasActiveCart}';
  }
}