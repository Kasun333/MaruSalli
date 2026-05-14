import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../../config/dependency_injection/providers.dart';
import '../../../../../config/routes/route_names.dart';
import '../viewmodels/home_viewmodel.dart';
import '../widgets/card_tile.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(homeViewModelProvider.notifier).loadCards();
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(homeViewModelProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Wallet'),
        actions: [
          IconButton(
            icon: const Icon(Icons.person_outline),
            onPressed: () => context.push(RouteNames.profile),
          ),
        ],
      ),
      body: _buildBody(state),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // In a real app, show a dialog or navigate to Add Card page
          ref.read(homeViewModelProvider.notifier).addCard(
                label: 'New Travel Card',
                currency: 'USD',
                colorHex: '#0ECDA8',
              );
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildBody(HomeState state) {
    return switch (state) {
      HomeInitial() || HomeLoading() => const Center(
          child: CircularProgressIndicator(),
        ),
      HomeError(message: final msg) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(msg, style: const TextStyle(color: Colors.red)),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => ref.read(homeViewModelProvider.notifier).loadCards(),
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      HomeLoaded(cards: final cards) => cards.isEmpty
          ? const Center(child: Text('No cards yet. Add one!'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: cards.length,
              itemBuilder: (context, index) {
                final card = cards[index];
                return CardTile(
                  card: card,
                  onDelete: () => ref
                      .read(homeViewModelProvider.notifier)
                      .deleteCard(card.id),
                );
              },
            ),
    };
  }
}
