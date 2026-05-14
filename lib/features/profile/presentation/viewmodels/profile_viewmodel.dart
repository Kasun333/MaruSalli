import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/profile_entity.dart';
import '../../domain/usecases/get_profile_usecase.dart';

sealed class ProfileState {
  const ProfileState();
}

class ProfileInitial extends ProfileState { const ProfileInitial(); }
class ProfileLoading extends ProfileState { const ProfileLoading(); }
class ProfileLoaded extends ProfileState {
  final ProfileEntity profile;
  const ProfileLoaded(this.profile);
}
class ProfileError extends ProfileState {
  final String message;
  const ProfileError(this.message);
}

class ProfileViewModel extends StateNotifier<ProfileState> {
  final GetProfileUseCase _getProfileUseCase;

  ProfileViewModel(this._getProfileUseCase) : super(const ProfileInitial());

  Future<void> loadProfile() async {
    state = const ProfileLoading();
    final result = await _getProfileUseCase();
    result.fold(
      (failure) => state = ProfileError(failure.message),
      (profile) => state = ProfileLoaded(profile),
    );
  }
}
