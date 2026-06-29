import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taheal_platform/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:taheal_platform/features/auth/presentation/cubit/auth_state.dart';
import '../widgets/auth_background.dart';
import '../widgets/auth_header.dart';
import '../widgets/auth_text_field.dart';
import '../widgets/auth_button.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';

class OtpVerificationPage extends StatefulWidget {
  const OtpVerificationPage({super.key});

  @override
  State<OtpVerificationPage> createState() => _OtpVerificationPageState();
}

class _OtpVerificationPageState extends State<OtpVerificationPage> {
  final _otpController = TextEditingController();
  int _secondsRemaining = 60;
  bool _canResend = false;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  @override
  void dispose() {
    _otpController.dispose();
    super.dispose();
  }

  void _startTimer() {
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted) {
        setState(() {
          if (_secondsRemaining > 0) {
            _secondsRemaining--;
            _startTimer();
          } else {
            _canResend = true;
          }
        });
      }
    });
  }

  void _handleVerify() {
    if (_otpController.text.length != 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('يرجى إدخال رمز التحقق المكون من 6 أرقام')),
      );
      return;
    }
    context.read<AuthCubit>().verifyOtp(otp: _otpController.text);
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
          if (state is OtpVerified) {
            Navigator.of(context).pushNamed('/reset-password');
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
                      title: 'التحقق من البريد',
                      subtitle: 'أدخل الرمز المرسل إلى بريدك الإلكتروني',
                    ),
                    SizedBox(height: MediaQuery.of(context).size.height * 0.1),
                    AuthTextField(
                      label: 'رمز التحقق',
                      hint: '000000',
                      controller: _otpController,
                      keyboardType: TextInputType.number,
                      prefixIcon: Icons.pin_rounded,
                    ),
                    SizedBox(height: MediaQuery.of(context).size.height * 0.04),
                    if (_canResend)
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            _secondsRemaining = 60;
                            _canResend = false;
                            _startTimer();
                          });
                          context.read<AuthCubit>().resendOtp();
                        },
                        child: Text(
                          'إعادة إرسال الرمز',
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      )
                    else
                      Text(
                        'إعادة الإرسال في $_secondsRemaining ثانية',
                        style: AppTextStyles.bodySmall,
                      ),
                    SizedBox(height: MediaQuery.of(context).size.height * 0.08),
                    BlocBuilder<AuthCubit, AuthState>(
                      builder: (context, state) {
                        final isLoading = state is AuthLoading;
                        return AuthButton(
                          label: 'التحقق',
                          onPressed: _handleVerify,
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
