import '../../domain/entities/user_entity.dart';

/// Data transfer object for the user.
/// Handles JSON serialisation; maps to/from UserEntity.
class UserModel {
  final String id;
  final String name;
  final String email;
  final String? avatarUrl;

  const UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.avatarUrl,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        id:        json['id']         as String,
        name:      json['name']       as String,
        email:     json['email']      as String,
        avatarUrl: json['avatar_url'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'id':         id,
        'name':       name,
        'email':      email,
        'avatar_url': avatarUrl,
      };

  UserEntity toEntity() => UserEntity(
        id:        id,
        name:      name,
        email:     email,
        avatarUrl: avatarUrl,
      );

  factory UserModel.fromEntity(UserEntity entity) => UserModel(
        id:        entity.id,
        name:      entity.name,
        email:     entity.email,
        avatarUrl: entity.avatarUrl,
      );
}
