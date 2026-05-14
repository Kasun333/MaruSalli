import '../../domain/entities/profile_entity.dart';

class ProfileModel {
  final String id;
  final String name;
  final String email;
  final String? bio;

  const ProfileModel({
    required this.id,
    required this.name,
    required this.email,
    this.bio,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) => ProfileModel(
        id:    json['id']    as String,
        name:  json['name']  as String,
        email: json['email'] as String,
        bio:   json['bio']   as String?,
      );

  Map<String, dynamic> toJson() => {
        'id':    id,
        'name':  name,
        'email': email,
        'bio':   bio,
      };

  ProfileEntity toEntity() => ProfileEntity(
        id:    id,
        name:  name,
        email: email,
        bio:   bio,
      );
}
