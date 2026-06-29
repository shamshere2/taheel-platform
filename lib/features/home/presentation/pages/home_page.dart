import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taheal_platform/core/storage/token_storage.dart';
import 'package:taheal_platform/features/auth/presentation/pages/login_page.dart';
import 'package:taheal_platform/features/home/presentation/sections/features_header_card.dart';
import 'package:taheal_platform/features/home/presentation/sections/features_list_section.dart';
import 'package:taheal_platform/features/home/presentation/sections/footer_section.dart';
import 'package:taheal_platform/features/home/presentation/sections/how_it_works_section.dart';
import 'package:taheal_platform/features/home/presentation/sections/pricing_section.dart';
import '../widgets/hero_section.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeOut,
    );
    _fadeController.forward();
    _checkExistingSession();
  }

  void _checkExistingSession() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final tokenStorage = context.read<TokenStorage>();
      final token = tokenStorage.getToken();
      final role = tokenStorage.getRole();
      if (token != null && token.isNotEmpty) {
        if (role == 'Parent' || role == 'parent') {
          Navigator.of(context).pushReplacementNamed('/parent-dashboard');
        } else if (role != null) {
          Navigator.of(context).pushReplacementNamed('/dashboard');
        } else {
          Navigator.of(context).pushReplacementNamed('/parent-dashboard');
        }
      }
    });
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            // Top App Bar
            SliverAppBar(
              pinned: true,
              backgroundColor: AppColors.surface,
              surfaceTintColor: Colors.transparent,
              elevation: 0,
              shadowColor: AppColors.cardShadow,
              toolbarHeight: 64,
              flexibleSpace: _buildAppBar(),
            ),

            SliverToBoxAdapter(
              child: Column(
                children: [
                  // 1. Hero Section
                  const HeroSection(),

                  // 2. Feature Main Card
                  const FeaturesHeaderCard(),

                  // 3. Features List
                  const FeaturesListSection(),

                  // 4. How It Works
                  const HowItWorksSection(),

                  // 5. Pricing
                  const PricingSection(),

                  // 6. Footer
                  const FooterSection(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar() {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          children: [
            // Login button (left in RTL = visually left)
            _LoginButton(),
            const Spacer(),
            // Logo center
            Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    gradient: AppColors.heroGradient,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.psychology,
                    color: Colors.white,
                    size: 18,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  'تأهيل',
                  style: AppTextStyles.titleLarge.copyWith(
                    color: AppColors.primary,
                    fontSize: 17,
                  ),
                ),
              ],
            ),
            const Spacer(),
            // Greeting right
            Text(
              'أهلاً 👋',
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.textSecondary,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LoginButton extends StatefulWidget {
  @override
  State<_LoginButton> createState() => _LoginButtonState();
}

class _LoginButtonState extends State<_LoginButton> {
  bool _pressed = false;

  void _navigateToLogin() {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (context) => const LoginPage()));
  }
  // void _navigateToLogin() {
  //   Navigator.of(context).push(
  //     MaterialPageRoute(builder: (context) => const ParentDashboardPage()),
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) {
        setState(() => _pressed = false);
        _navigateToLogin();
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedScale(
        scale: _pressed ? 0.95 : 1.0,
        duration: const Duration(milliseconds: 120),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
          decoration: BoxDecoration(
            gradient: AppColors.heroGradient,
            borderRadius: BorderRadius.circular(22),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withOpacity(0.35),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: const Text('دخول', style: AppTextStyles.labelLarge),
        ),
      ),
    );
  }
}
