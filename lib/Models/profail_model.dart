class User {
  final String name;
  final String email;
  final String phone;

  new({required this.name, required this.email, required this.phone});
  factory User.fromjson(Map json) {
    return User(name: json["name"], email: json["email"], phone: json["phone"]);
  }
}
