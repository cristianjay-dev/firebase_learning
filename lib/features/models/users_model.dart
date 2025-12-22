
class UsersModel {
  final String id;
  final String username;
  final String firstname;
  final String lastname;
  final String email;
  final String password;

  UsersModel({
    required this.id,
    required this.username,
    required this.firstname,
    required this.lastname,
    required this.email,
    required this.password,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'username': username,
      'firstname': firstname,
      'lastname': lastname,
      'email': email,
      'password': password,
    };
  }
}


