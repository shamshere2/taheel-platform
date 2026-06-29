import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taheal_platform/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:taheal_platform/features/auth/presentation/cubit/auth_state.dart';
import '../widgets/auth_background.dart';
import '../widgets/auth_header.dart';
import '../widgets/auth_text_field.dart';
import '../widgets/auth_button.dart';
import '../../../../core/constants/app_colors.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _handleSendOtp() {
    if (_emailController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('يرجى إدخال بريدك الإلكتروني')),
      );
      return;
    }
    context.read<AuthCubit>().sendOtp(emailOrPhone: _emailController.text);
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
          if (state is OtpSent) {
            Navigator.of(context).pushNamed('/otp-verification');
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
                      title: 'استعادة كلمة المرور',
                      subtitle: 'أدخل بريدك الإلكتروني لاستعادة حسابك',
                    ),
                    SizedBox(height: MediaQuery.of(context).size.height * 0.1),
                    AuthTextField(
                      label: 'البريد الإلكتروني',
                      hint: 'name@example.com',
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      prefixIcon: Icons.email_rounded,
                    ),
                    SizedBox(height: MediaQuery.of(context).size.height * 0.08),
                    BlocBuilder<AuthCubit, AuthState>(
                      builder: (context, state) {
                        final isLoading = state is AuthLoading;
                        return AuthButton(
                          label: 'إرسال رمز التحقق',
                          onPressed: _handleSendOtp,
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
