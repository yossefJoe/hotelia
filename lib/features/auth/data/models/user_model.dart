class UserModel {
  final int? id;
  final String email;
  final String password;
  final String username;
  final String image;
  final String? bio;
  final String? birthday;
  final String? gender;

  UserModel({
    this.id,
    required this.email,
    required this.password,
    required this.username,
    required this.image,
    this.bio,
    this.birthday,
    this.gender,
  });

  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "email": email,
      "password": password,
      "username": username,
      "userimage": image,
      "bio": bio,
      "birthday": birthday,
      "gender": gender,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map["id"],
      email: map["email"] ?? "",
      password: map["password"] ?? "",
      username: map["username"] ?? "",
      image: map["userimage"] ?? "",
      bio: map["bio"],
      birthday: map["birthday"],
    );
  }

  UserModel copyWith({
    int? id,
    String? email,
    String? password,
    String? username,
    String? image,
    String? bio,
    String? birthday,
        String? gender,
  }) {
    return UserModel(
      id: id ?? this.id,
      email: email ?? this.email,
      password: password ?? this.password,
      username: username ?? this.username,
      image: image ?? this.image,
      bio: bio ?? this.bio,
      birthday: birthday ?? this.birthday,
      gender: gender ?? this.gender,
    );
  }
}
