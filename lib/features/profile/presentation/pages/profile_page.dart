import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../../config/dependency_injection/providers.dart';
import '../viewmodels/profile_viewmodel.dart';

class ProfilePage extends ConsumerStatefulWidget {
  const ProfilePage({super.key});

  @override
  ConsumerState<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends ConsumerState<ProfilePage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(profileViewModelProvider.notifier).loadProfile();
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(profileViewModelProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => ref.read(authViewModelProvider.notifier).logout(),
          ),
        ],
      ),
      body: _buildBody(state),
    );
  }

  Widget _buildBody(ProfileState state) {
    return switch (state) {
      ProfileInitial() || ProfileLoading() => const Center(child: CircularProgressIndicator()),
      ProfileError(message: final msg) => Center(child: Text(msg)),
      ProfileLoaded(profile: final profile) => Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              const CircleAvatar(
                radius: 50,
                child: Icon(Icons.person, size: 50),
              ),
              const SizedBox(height: 24),
              Text(profile.name, style: Theme.of(context).textTheme.displaySmall),
              Text(profile.email, style: Theme.of(context).textTheme.bodyLarge),
              const SizedBox(height: 16),
              if (profile.bio != null) Text(profile.bio!),
              const Spacer(),
              ElevatedButton(
                onPressed: () {
                  // TODO: Edit Profile
                },
                child: const Text('Edit Profile'),
              ),
            ],
          ),
        ),
    };
  }
}
