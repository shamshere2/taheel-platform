import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taheal_platform/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:taheal_platform/features/auth/presentation/cubit/auth_state.dart';
import '../widgets/auth_background.dart';
import '../widgets/auth_header.dart';
import '../widgets/password_field.dart';
import '../widgets/auth_button.dart';
import '../../../../core/constants/app_colors.dart';

class ResetPasswordPage extends StatefulWidget {
  const ResetPasswordPage({super.key});

  @override
  State<ResetPasswordPage> createState() => _ResetPasswordPageState();
}

class _ResetPasswordPageState extends State<ResetPasswordPage> {
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _handleResetPassword() {
    if (_passwordController.text.isEmpty ||
        _confirmPasswordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('يرجى ملء جميع الحقول')),
      );
      return;
    }
    if (_passwordController.text != _confirmPasswordController.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('كلمات المرور غير متطابقة')),
      );
      return;
    }
    context.read<AuthCubit>().resetPassword(password: _passwordController.text);
  }

  @override
  Widget build(BuildContext context) {
    return AuthBackground(
      child: BlocListener<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is AuthError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          }
          if (state is PasswordReset) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('تم تحديث كلمة المرور بنجاح'),
              ),
            );
            Navigator.of(context).popUntil((route) => route.isFirst);
          }
        },
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            leading: BackButton(
              color: AppColors.textPrimary,
            ),
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    const AuthHeader(
                      title: 'إنشاء كلمة مرور جديدة',
                      subtitle: 'تأكد من أن كلمة المرور آمنة وقوية',
                    ),
                    SizedBox(height: MediaQuery.of(context).size.height * 0.1),
                    PasswordField(
                      label: 'كلمة المرور الجديدة',
                      controller: _passwordController,
                    ),
                    const SizedBox(height: 16),
                    PasswordField(
                      label: 'تأكيد كلمة المرور',
                      controller: _confirmPasswordController,
                    ),
                    SizedBox(height: MediaQuery.of(context).size.height * 0.1),
                    BlocBuilder<AuthCubit, AuthState>(
                      builder: (context, state) {
                        final isLoading = state is AuthLoading;
                        return AuthButton(
                          label: 'تحديث كلمة المرور',
                          onPressed: _handleResetPassword,
                          isLoading: isLoading,
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
