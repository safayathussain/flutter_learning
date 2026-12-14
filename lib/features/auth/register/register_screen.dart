import 'package:flutter/material.dart';
import 'package:learning/app/constants/colors.dart';
import 'package:learning/app/widgets/button.dart';
import 'package:learning/app/widgets/input.dart';
import 'package:go_router/go_router.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          keyboardDismissBehavior:
              ScrollViewKeyboardDismissBehavior.onDrag,
          padding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 30,
          ),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: MediaQuery.of(context).size.height -
                  MediaQuery.of(context).padding.vertical -
                  60,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Register to Tern',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const Text(
                  'Plan, track and ship work with your team.',
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 20),

                const TextInput(
                  labelText: 'Full Name',
                ),
                const SizedBox(height: 10),

                const TextInput(
                  labelText: 'Email',
                ),
                const SizedBox(height: 10),

                const TextInput(
                  labelText: 'Password',
                  obscureText: true,
                ),
                const SizedBox(height: 20),

                Button(
                  text: 'Register',
                  buttonType: "primary",
                  onPressed: () {},
                  isFullWidth: true,
                  size: ButtonSize.lg,
                ),
                const SizedBox(height: 10),

                Button(
                  text: 'Login',
                  buttonType: "secondary",
                  onPressed: () {
                    context.go("/login");
                  },
                  isFullWidth: true,
                  size: ButtonSize.lg,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
} 