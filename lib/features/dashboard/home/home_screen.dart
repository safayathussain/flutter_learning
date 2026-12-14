import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:learning/app/widgets/navbar.dart';
import 'package:learning/features/auth/controllers/auth_controller.dart';
import 'package:learning/features/auth/domain/auth_state.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authControllerProvider);
    final greeting = authState is Authenticated
        ? "Hi ${authState.user.fullName}, Welcome to Home Page"
        : 'Hi';

    return Scaffold(
      bottomNavigationBar: Navbar(selectedIndex: selectedIndex),
      body: Container(
        padding: const EdgeInsets.only(top: 80, left: 20, right: 20),
        child: Text(
          greeting,
          style: TextStyle(fontSize: 30, fontWeight: FontWeight.w500),
        ),
      ),
    );
  }
}
