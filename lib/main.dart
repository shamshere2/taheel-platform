import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:taheal_platform/features/children/data/datasources/children_remote_data_source.dart';
import 'package:taheal_platform/features/children/data/repositories/children_repository_impl.dart';
import 'package:taheal_platform/features/children/domain/repositories/children_repository.dart';
import 'package:taheal_platform/features/children/domain/usecases/get_child_home_plan_usecase.dart';
import 'package:taheal_platform/features/children/domain/usecases/get_child_profile_usecase.dart';
import 'package:taheal_platform/features/children/domain/usecases/get_child_progress_usecase.dart';
import 'package:taheal_platform/features/children/domain/usecases/get_child_sessions_usecase.dart';
import 'package:taheal_platform/features/children/models/child_model_extensions.dart';
import 'package:taheal_platform/features/children/presentation/cubit/child_profile_cubit.dart';
import 'package:taheal_platform/features/children/presentation/cubit/children_cubit.dart';
import 'package:taheal_platform/features/dashboard/data/datasources/dashboard_remote_data_source.dart';
import 'package:taheal_platform/features/dashboard/data/repositories/dashboard_repository_impl.dart';
import 'package:taheal_platform/features/dashboard/domain/repositories/dashboard_repository.dart';
import 'package:taheal_platform/features/dashboard/domain/usecases/fetch_dashboard_overview_usecase.dart';
import 'package:taheal_platform/features/dashboard/presentation/cubit/dashboard_cubit.dart';
import 'package:taheal_platform/features/home/presentation/pages/home_page.dart';
import 'core/auth/auth_guard.dart';
import 'core/constants/api_constants.dart';
import 'core/constants/app_colors.dart';
import 'core/network/dio_client.dart';
import 'core/network/network_diagnostics.dart';
import 'core/storage/token_storage.dart';
import 'features/auth/data/datasources/auth_remote_data_source.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/domain/repositories/auth_repository.dart';
import 'features/auth/domain/usecases/auth_use_cases.dart';
import 'features/auth/presentation/cubit/auth_cubit.dart';
import 'features/auth/presentation/pages/login_page.dart';
import 'features/auth/presentation/pages/otp_verification_page.dart';
import 'features/auth/presentation/pages/register_page.dart';
import 'features/auth/presentation/pages/reset_password_page.dart';
import 'features/dashboard/presentation/pages/dashboard_page.dart';
import 'features/dashboard/presentation/pages/parent_dashboard_page.dart';
import 'features/children/presentation/pages/child_profile_page.dart';
import 'features/children/presentation/pages/children_page.dart';
import 'features/reports/presentation/pages/reports_page.dart';
import 'features/reports/data/datasources/reports_remote_data_source.dart';
import 'features/reports/data/repositories/reports_repository_impl.dart';
import 'features/reports/domain/repositories/reports_repository.dart';
import 'features/rehabilitation_plan/data/datasources/rehabilitation_plan_remote_data_source.dart';
import 'features/rehabilitation_plan/data/repositories/rehabilitation_plan_repository_impl.dart';
import 'features/rehabilitation_plan/domain/repositories/rehabilitation_plan_repository.dart';
import 'features/rehabilitation_plan/presentation/pages/rehabilitation_plan_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  NetworkDiagnostics.printDiagnostics();

  final sharedPreferences = await SharedPreferences.getInstance();

  final tokenStorage = TokenStorage(sharedPreferences);
  final dioClient = DioClient(
    baseUrl: ApiConstants.baseUrl,
    tokenStorage: tokenStorage,
  );

  final authRepository = AuthRepositoryImpl(
    remoteDataSource: AuthRemoteDataSource(dioClient: dioClient),
    tokenStorage: tokenStorage,
  );
  final childrenRepository = ChildrenRepositoryImpl(
    remoteDataSource: ChildrenRemoteDataSourceImpl(dioClient: dioClient),
  );
  final dashboardRepository = DashboardRepositoryImpl(
    remoteDataSource: DashboardRemoteDataSource(dioClient: dioClient),
  );
  final reportsRepository = ReportsRepositoryImpl(
    remoteDataSource: ReportsRemoteDataSource(dioClient: dioClient),
  );
  final rehabilitationPlanRepository = RehabilitationPlanRepositoryImpl(
    remoteDataSource: RehabilitationPlanRemoteDataSource(
      dioClient: dioClient,
      tokenStorage: tokenStorage,
    ),
  );

  runApp(
    TahealPlatformApp(
      authRepository: authRepository,
      childrenRepository: childrenRepository,
      dashboardRepository: dashboardRepository,
      reportsRepository: reportsRepository,
      rehabilitationPlanRepository: rehabilitationPlanRepository,
      tokenStorage: tokenStorage,
    ),
  );
}

class TahealPlatformApp extends StatelessWidget {
  final AuthRepository authRepository;
  final ChildrenRepository childrenRepository;
  final DashboardRepository dashboardRepository;
  final ReportsRepository reportsRepository;
  final RehabilitationPlanRepository rehabilitationPlanRepository;
  final TokenStorage tokenStorage;

  const TahealPlatformApp({
    super.key,
    required this.authRepository,
    required this.childrenRepository,
    required this.dashboardRepository,
    required this.reportsRepository,
    required this.rehabilitationPlanRepository,
    required this.tokenStorage,
  });

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<AuthRepository>.value(value: authRepository),
        RepositoryProvider<ChildrenRepository>.value(value: childrenRepository),
        RepositoryProvider<DashboardRepository>.value(
          value: dashboardRepository,
        ),
        RepositoryProvider<ReportsRepository>.value(
          value: reportsRepository,
        ),
        RepositoryProvider<RehabilitationPlanRepository>.value(
          value: rehabilitationPlanRepository,
        ),
        RepositoryProvider<TokenStorage>.value(value: tokenStorage),
      ],
      child: BlocProvider(
        create: (context) => AuthCubit(
          loginUseCase: LoginUseCase(authRepository),
          registerUseCase: RegisterUseCase(authRepository),
          forgotPasswordUseCase: ForgotPasswordUseCase(authRepository),
          verifyOtpUseCase: VerifyOtpUseCase(authRepository),
          resetPasswordUseCase: ResetPasswordUseCase(authRepository),
          logoutUseCase: LogoutUseCase(authRepository),
        ),
        child: MaterialApp(
          title: 'Taheal Platform',
          debugShowCheckedModeBanner: false,
          locale: const Locale('ar'),
          builder: (context, child) {
            return Directionality(
              textDirection: TextDirection.rtl,
              child: child!,
            );
          },
          theme: ThemeData(
            useMaterial3: true,
            fontFamily: 'Cairo',
            colorScheme: ColorScheme.fromSeed(
              seedColor: AppColors.primary,
              background: AppColors.background,
            ),
            scaffoldBackgroundColor: AppColors.background,
            appBarTheme: const AppBarTheme(
              backgroundColor: Colors.white,
              surfaceTintColor: Colors.transparent,
              elevation: 0,
            ),
          ),
          home: const HomeScreen(),
          routes: {
            '/login': (_) => const LoginPage(),
            '/register': (_) => const RegisterPage(),
            '/otp-verification': (_) => const OtpVerificationPage(),
            '/reset-password': (_) => const ResetPasswordPage(),
            '/dashboard': (_) => const DashboardPage(),
            '/parent-dashboard': (context) => AuthGuard(
              tokenStorage: tokenStorage,
              child: BlocProvider(
                create: (context) => DashboardCubit(
                  fetchDashboardOverviewUseCase: FetchDashboardOverviewUseCase(
                    context.read<DashboardRepository>(),
                  ),
                ),
                child: const ParentDashboardPage(),
              ),
            ),
            '/children': (context) => AuthGuard(
              tokenStorage: tokenStorage,
              child: BlocProvider(
                create: (context) => ChildrenCubit(
                  repository: context.read<ChildrenRepository>(),
                ),
                child: const ChildrenPage(),
              ),
            ),
            '/child-profile': (context) =>
                _buildChildProfileRoute(context, tokenStorage),
            '/child-progress': (context) => _buildChildProfileRoute(
              context,
              tokenStorage,
              initialTabIndex: 0,
            ),
            '/child-home-plan': (context) => _buildChildProfileRoute(
              context,
              tokenStorage,
              initialTabIndex: 1,
            ),
            '/child-sessions': (context) => _buildChildProfileRoute(
              context,
              tokenStorage,
              initialTabIndex: 2,
            ),
            '/reports': (context) {
              final args = ModalRoute.of(context)?.settings.arguments;
              final childId = args is String ? args : '1';
              return ReportsPage(childId: childId);
            },
            '/rehabilitation-plan': (context) {
              final args = ModalRoute.of(context)?.settings.arguments;
              final childId = args is int ? args : 1;
              return RehabilitationPlanPage(childId: childId);
            },
          },
        ),
      ),
    );
  }

  static Widget _buildChildProfileRoute(
    BuildContext context,
    TokenStorage tokenStorage, {
    int? initialTabIndex,
  }) {
    final args = ModalRoute.of(context)?.settings.arguments;
    final child = parseChildRouteArguments(args);
    final tabIndex = initialTabIndex ?? parseChildProfileInitialTab(args);
    final repository = context.read<ChildrenRepository>();

    return AuthGuard(
      tokenStorage: tokenStorage,
      child: BlocProvider(
        create: (_) => ChildProfileCubit(
          getChildProfileUseCase: GetChildProfileUseCase(repository),
          getChildProgressUseCase: GetChildProgressUseCase(repository),
          getChildHomePlanUseCase: GetChildHomePlanUseCase(repository),
          getChildSessionsUseCase: GetChildSessionsUseCase(repository),
        )..loadChildDetails(childId: child?.id ?? '', previewChild: child),
        child: ChildProfilePage(child: child, initialTabIndex: tabIndex),
      ),
    );
  }
}
