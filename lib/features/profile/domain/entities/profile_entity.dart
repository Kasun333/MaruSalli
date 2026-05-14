import 'package:equatable/equatable.dart';

class ProfileEntity extends Equatable {
  final String id;
  final String name;
  final String email;
  final String? bio;

  const ProfileEntity({
    required this.id,
    required this.name,
    required this.email,
    this.bio,
  });

  @override
  List<Object?> get props => [id, name, email, bio];
}
