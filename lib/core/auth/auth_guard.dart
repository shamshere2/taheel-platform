import 'package:flutter/material.dart';
import 'package:taheal_platform/core/storage/token_storage.dart';
import 'package:taheal_platform/features/auth/presentation/pages/login_page.dart';

class AuthGuard extends StatelessWidget {
  final Widget child;
  final TokenStorage tokenStorage;

  const AuthGuard({super.key, required this.child, required this.tokenStorage});

  @override
  Widget build(BuildContext context) {
    final token = tokenStorage.getToken();

    if (token == null || token.isEmpty) {
      return const LoginPage();
    }

    return child;
  }
}
