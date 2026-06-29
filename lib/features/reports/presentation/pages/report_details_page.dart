import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taheal_platform/core/constants/app_colors.dart';
import 'package:taheal_platform/features/children/presentation/navigation/children_navigation.dart';
import 'package:taheal_platform/features/children/presentation/widgets/children_bottom_nav_bar.dart';
import 'package:taheal_platform/features/reports/domain/models/report_model.dart';
import '../cubit/report_details_cubit.dart';
import '../widgets/report_details_app_bar.dart';
import '../widgets/report_details_header.dart';
import '../widgets/ai_analysis_summary_card.dart';
import '../widgets/performance_metrics_grid.dart';
import '../widgets/specialist_report_card.dart';
import '../widgets/pdf_actions_section.dart';

class ReportDetailsPage extends StatefulWidget {
  final int reportId;

  const ReportDetailsPage({
    super.key,
    required this.reportId,
    ReportModel? report,
  });

  @override
  State<ReportDetailsPage> createState() => _ReportDetailsPageState();
}

class _ReportDetailsPageState extends State<ReportDetailsPage> {
  int _selectedNavIndex = 2;
  bool _isLoadingPdf = false;

  @override
  void initState() {
    super.initState();
    context.read<ReportDetailsCubit>().loadReportDetails(widget.reportId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: ReportDetailsAppBar(
        onBackTapped: () => Navigator.pop(context),
        onNotificationTapped: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('لا توجد إشعارات جديدة')),
          );
        },
      ),
      body: BlocBuilder<ReportDetailsCubit, ReportDetailsState>(
        builder: (context, state) {
          if (state is ReportDetailsLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is ReportDetailsLoaded) {
            final report = state.reportDetails;
            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ReportDetailsHeader(report: report),
                  const SizedBox(height: 24),
                  AiAnalysisSummaryCard(
                    progressPercentage: report.progressPercentage,
                    subtitle:
                        'الأداء الحالي للطفل إيجابي جداً ويحقق تقدماً ملحوظاً',
                  ),
                  const SizedBox(height: 24),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Text(
                      'مقاييس الأداء',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  PerformanceMetricsGrid(report: report),
                  const SizedBox(height: 24),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Text(
                      'تقرير الأخصائي',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  SpecialistReportCard(report: report),
                  const SizedBox(height: 24),
                  PdfActionsSection(
                    isLoading: _isLoadingPdf,
                    onViewTapped: () async {
                      setState(() => _isLoadingPdf = true);
                      context.read<ReportDetailsCubit>().viewPdf(
                        widget.reportId,
                      );
                      setState(() => _isLoadingPdf = false);
                      if (mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'سيتم فتح التقرير في المتصفح قريباً...',
                            ),
                          ),
                        );
                      }
                    },
                    onDownloadTapped: () async {
                      setState(() => _isLoadingPdf = true);
                      context.read<ReportDetailsCubit>().downloadPdf(
                        widget.reportId,
                      );
                      setState(() => _isLoadingPdf = false);
                      if (mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('سيبدأ تحميل التقرير قريباً...'),
                          ),
                        );
                      }
                    },
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            );
          } else if (state is ReportDetailsError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.error_outline,
                    size: 48,
                    color: AppColors.textSecondary,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'حدث خطأ في تحميل التقرير',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => context
                        .read<ReportDetailsCubit>()
                        .loadReportDetails(widget.reportId),
                    child: const Text('إعادة المحاولة'),
                  ),
                ],
              ),
            );
          } else {
            return const Center(child: Text('لم يتم تحميل البيانات'));
          }
        },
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
    );
  }
}
