import 'package:carl_blog/core/common/entities/user.dart';

class UserModel extends User {
  UserModel({
    required super.id, 
    required super.email, 
    required super.name
  });

  // bcus the data will come in json format from supabase after i have converted to json fomr the datasource class
  // i have to extract the data from json to create a user model
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? '',
      email: json['email'] ?? '',
      name: json['name'] ?? '',
    );
  }

  UserModel copyWith({
    String? id,
    String? email,
    String? name,
  }) {
    return UserModel(
      id: id ?? this.id,
      email: email ?? this.email,
      name: name ?? this.name,
    );
  }
}
