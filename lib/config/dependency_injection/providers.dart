import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../core/network/dio_client.dart';
import '../../core/network/network_info.dart';
import '../../core/constants/storage_keys.dart';

// Auth Imports
import '../../features/auth/data/datasources/remote/auth_remote_datasource.dart';
import '../../features/auth/data/datasources/local/auth_local_datasource.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/domain/usecases/login_usecase.dart';
import '../../features/auth/domain/usecases/logout_usecase.dart';
import '../../features/auth/domain/usecases/get_current_user_usecase.dart';
import '../../features/auth/presentation/viewmodels/auth_viewmodel.dart';

// Home Imports
import '../../features/home/data/datasources/remote/home_remote_datasource.dart';
import '../../features/home/data/datasources/local/home_local_datasource.dart';
import '../../features/home/data/repositories/home_repository_impl.dart';
import '../../features/home/domain/repositories/home_repository.dart';
import '../../features/home/domain/usecases/get_cards_usecase.dart';
import '../../features/home/domain/usecases/add_card_usecase.dart';
import '../../features/home/domain/usecases/delete_card_usecase.dart';
import '../../features/home/presentation/viewmodels/home_viewmodel.dart';

// Profile Imports
import '../../features/profile/data/datasources/remote/profile_remote_datasource.dart';
import '../../features/profile/data/repositories/profile_repository_impl.dart';
import '../../features/profile/domain/repositories/profile_repository.dart';
import '../../features/profile/domain/usecases/get_profile_usecase.dart';
import '../../features/profile/presentation/viewmodels/profile_viewmodel.dart';

// ── Core Infrastructure Providers ─────────────────────────────────────────────

final dioProvider = Provider<Dio>((ref) => DioClient.instance);

final connectivityProvider = Provider<Connectivity>((ref) => Connectivity());

final networkInfoProvider = Provider<NetworkInfo>(
  (ref) => NetworkInfoImpl(ref.read(connectivityProvider)),
);

// ── Auth Feature Providers ─────────────────────────────────────────────────────

final authRemoteDataSourceProvider = Provider<AuthRemoteDataSource>(
  (ref) => AuthRemoteDataSourceImpl(ref.read(dioProvider)),
);

final authLocalDataSourceProvider = Provider<AuthLocalDataSource>(
  (ref) => AuthLocalDataSourceImpl(Hive.box(StorageKeys.authBox)),
);

final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => AuthRepositoryImpl(
    ref.read(authRemoteDataSourceProvider),
    ref.read(authLocalDataSourceProvider),
    ref.read(networkInfoProvider),
  ),
);

final loginUseCaseProvider = Provider<LoginUseCase>(
  (ref) => LoginUseCase(ref.read(authRepositoryProvider)),
);

final logoutUseCaseProvider = Provider<LogoutUseCase>(
  (ref) => LogoutUseCase(ref.read(authRepositoryProvider)),
);

final getCurrentUserUseCaseProvider = Provider<GetCurrentUserUseCase>(
  (ref) => GetCurrentUserUseCase(ref.read(authRepositoryProvider)),
);

final authViewModelProvider = StateNotifierProvider<AuthViewModel, AuthState>(
  (ref) => AuthViewModel(
    loginUseCase: ref.read(loginUseCaseProvider),
    logoutUseCase: ref.read(logoutUseCaseProvider),
    getCurrentUserUseCase: ref.read(getCurrentUserUseCaseProvider),
  ),
);

// ── Home Feature Providers ─────────────────────────────────────────────────────

final homeRemoteDataSourceProvider = Provider<HomeRemoteDataSource>(
  (ref) => HomeRemoteDataSourceImpl(ref.read(dioProvider)),
);

final homeLocalDataSourceProvider = Provider<HomeLocalDataSource>(
  (ref) => HomeLocalDataSourceImpl(Hive.box(StorageKeys.cacheBox)),
);

final homeRepositoryProvider = Provider<HomeRepository>(
  (ref) => HomeRepositoryImpl(
    ref.read(homeRemoteDataSourceProvider),
    ref.read(homeLocalDataSourceProvider),
    ref.read(networkInfoProvider),
  ),
);

final getCardsUseCaseProvider = Provider<GetCardsUseCase>(
  (ref) => GetCardsUseCase(ref.read(homeRepositoryProvider)),
);

final addCardUseCaseProvider = Provider<AddCardUseCase>(
  (ref) => AddCardUseCase(ref.read(homeRepositoryProvider)),
);

final deleteCardUseCaseProvider = Provider<DeleteCardUseCase>(
  (ref) => DeleteCardUseCase(ref.read(homeRepositoryProvider)),
);

final homeViewModelProvider = StateNotifierProvider<HomeViewModel, HomeState>(
  (ref) => HomeViewModel(
    getCardsUseCase: ref.read(getCardsUseCaseProvider),
    addCardUseCase: ref.read(addCardUseCaseProvider),
    deleteCardUseCase: ref.read(deleteCardUseCaseProvider),
  ),
);

// ── Profile Feature Providers ──────────────────────────────────────────────────

final profileRemoteDataSourceProvider = Provider<ProfileRemoteDataSource>(
  (ref) => ProfileRemoteDataSourceImpl(ref.read(dioProvider)),
);

final profileRepositoryProvider = Provider<ProfileRepository>(
  (ref) => ProfileRepositoryImpl(
    ref.read(profileRemoteDataSourceProvider),
    ref.read(networkInfoProvider),
  ),
);

final getProfileUseCaseProvider = Provider<GetProfileUseCase>(
  (ref) => GetProfileUseCase(ref.read(profileRepositoryProvider)),
);

final profileViewModelProvider = StateNotifierProvider<ProfileViewModel, ProfileState>(
  (ref) => ProfileViewModel(ref.read(getProfileUseCaseProvider)),
);
