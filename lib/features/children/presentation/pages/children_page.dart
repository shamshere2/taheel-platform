import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taheal_platform/core/constants/app_colors.dart';
import '../../models/child_model.dart';
import '../cubit/children_cubit.dart';
import '../cubit/children_state.dart';
import '../widgets/children_app_bar.dart';
import '../widgets/section_header.dart';
import '../widgets/child_progress_card.dart';
import '../widgets/children_grid.dart';
import '../navigation/children_navigation.dart';
import '../widgets/children_bottom_nav_bar.dart';

class ChildrenPage extends StatefulWidget {
  const ChildrenPage({super.key});

  @override
  State<ChildrenPage> createState() => _ChildrenPageState();
}

class _ChildrenPageState extends State<ChildrenPage> {
  int _selectedNavIndex = 1;
  ChildModel? _selectedChild;

  @override
  void initState() {
    super.initState();
    context.read<ChildrenCubit>().loadChildren();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: ChildrenAppBar(
        onNotificationTapped: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('لا توجد إشعارات جديدة')),
          );
        },
      ),
      body: BlocConsumer<ChildrenCubit, ChildrenState>(
        listener: (context, state) {
          if (state is ChildrenLoaded && state.children.isNotEmpty) {
            _selectedChild = state.children.first;
          }
        },
        builder: (context, state) {
          if (state is ChildrenLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is ChildrenError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      state.message,
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: AppColors.textSecondary),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () =>
                          context.read<ChildrenCubit>().loadChildren(),
                      child: const Text('إعادة المحاولة'),
                    ),
                  ],
                ),
              ),
            );
          }

          final mainChild = state is ChildrenLoaded && state.children.isNotEmpty
              ? state.children.first
              : _selectedChild;

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionHeader(title: 'أطفالك'),
                const SizedBox(height: 16),
                if (state is ChildrenEmpty || mainChild == null)
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Text(
                      'لا يوجد أطفال مسجلون حالياً',
                      style: TextStyle(color: AppColors.textSecondary),
                    ),
                  )
                else
                  ChildProgressCard(
                    child: mainChild,
                    onViewDetails: () {
                      ChildrenNavigation.openChildProfile(
                        context,
                        child: mainChild,
                      );
                    },
                  ),
                const SizedBox(height: 32),
                ChildrenGrid(
                  onAddChildTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('إضافة طفل جديد')),
                    );
                  },
                  gridItemCount: 4,
                ),
                const SizedBox(height: 40),
              ],
            ),
          );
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
      activeIndex: 1,
      selectedChild: _selectedChild,
    );
  }
}
