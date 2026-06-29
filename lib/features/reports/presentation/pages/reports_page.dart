import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taheal_platform/core/constants/app_colors.dart';
import 'package:taheal_platform/features/children/models/child_model.dart';
import 'package:taheal_platform/features/children/presentation/navigation/children_navigation.dart';
import 'package:taheal_platform/features/children/presentation/widgets/children_bottom_nav_bar.dart';
import 'package:taheal_platform/features/reports/domain/repositories/reports_repository.dart';
import '../../domain/usecases/get_report_details_usecase.dart';
import '../cubit/report_details_cubit.dart';
import '../cubit/reports_cubit.dart';
import '../cubit/reports_state.dart';
import '../pages/report_details_page.dart';
import '../widgets/reports_app_bar.dart';
import '../widgets/reports_header.dart';
import '../widgets/report_card.dart';
import '../widgets/reports_section_header.dart';

class ReportsPage extends StatefulWidget {
  final String childId;
  const ReportsPage({super.key, required this.childId});

  @override
  State<ReportsPage> createState() => _ReportsPageState();
}

class _ReportsPageState extends State<ReportsPage> {
  int _selectedNavIndex = 2;
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const ReportsAppBar(title: 'تأهيل', notificationCount: 3),
      body: BlocProvider(
        create: (context) =>
            ReportsCubit(repository: context.read<ReportsRepository>())
              ..loadReports(widget.childId),
        child: BlocBuilder<ReportsCubit, ReportsState>(
          builder: (context, state) {
            if (state is ReportsLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is ReportsError) {
              return Center(child: Text(state.message));
            }
            if (state is ReportsEmpty) {
              return const Center(child: Text('لا توجد تقارير'));
            }
            if (state is ReportsLoaded) {
              final items = state.reports;
              return SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const ReportsHeader(
                      title: 'أطفالك',
                      subtitle: 'إدارة ومتابعة أطفالك',
                    ),
                    const SizedBox(height: 32),
                    const ReportsSectionHeader(title: 'التقارير'),
                    const SizedBox(height: 16),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: items.length,
                        separatorBuilder: (context, index) =>
                            const SizedBox(height: 12),
                        itemBuilder: (context, index) {
                          return ReportCard(
                            report: items[index],
                            onViewTapped: () {
                              final repository = context
                                  .read<ReportsRepository>();
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => BlocProvider(
                                    create: (context) => ReportDetailsCubit(
                                      getReportDetailsUseCase:
                                          GetReportDetailsUseCase(repository),
                                      viewPdfUseCase: ViewPdfUseCase(
                                        repository,
                                      ),
                                      downloadPdfUseCase: DownloadPdfUseCase(
                                        repository,
                                      ),
                                      generatePdfUseCase: GeneratePdfUseCase(
                                        repository,
                                      ),
                                    ),
                                    child: ReportDetailsPage(
                                      reportId:
                                          int.tryParse(items[index].id) ?? 1,
                                    ),
                                  ),
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              );
            }

            return const SizedBox.shrink();
          },
        ),
      ),
      bottomNavigationBar: ChildrenBottomNavBar(
        selectedIndex: _selectedNavIndex,
        onItemTapped: (index) {
          setState(() => _selectedNavIndex = index);
          _navigateToTab(index);
        },
      ),
    );
  }

  void _navigateToTab(int index) {
    ChildrenNavigation.handleChildrenBottomNav(
      context,
      index,
      activeIndex: 2,
      selectedChild: ChildModel(
        id: widget.childId,
        name: '',
        age: 0,
        status: '',
        progressTitle: '',
        progressPercentage: 0,
        lastSession: '',
      ),
    );
  }
}
