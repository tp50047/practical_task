import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../provider/home_screen_provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HomeScreenProvider>().fetchUsers();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Users'), centerTitle: true),
      body: Consumer<HomeScreenProvider>(
        builder: (context, homeScreenProvider, _) {
          if (homeScreenProvider.state == UserState.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (homeScreenProvider.state == UserState.loading) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      homeScreenProvider.errorMessage,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton.icon(
                      onPressed: homeScreenProvider.fetchUsers,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Retry'),
                    ),
                  ],
                ),
              ),
            );
          }

          if (homeScreenProvider.state == UserState.empty) {
            return const Center(
              child: Text('No users found', style: TextStyle(fontSize: 16)),
            );
          }

          return RefreshIndicator(
            onRefresh: homeScreenProvider.fetchUsers,
            child: ListView.separated(
              padding: const EdgeInsets.all(12),
              itemCount: homeScreenProvider.users.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final user = homeScreenProvider.users[index];
                return Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    leading: CircleAvatar(
                      child: Text(
                        user.name[0],
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    title: Text(
                      user.name,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(user.email),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
