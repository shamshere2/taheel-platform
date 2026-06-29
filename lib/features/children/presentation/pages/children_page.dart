import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taheal_platform/core/constants/app_colors.dart';
import 'package:taheal_platform/core/storage/token_storage.dart';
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

          final childrenList = state is ChildrenLoaded ? state.children : <ChildModel>[];
          final mainChild = childrenList.isNotEmpty
              ? childrenList.first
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
                  children: childrenList,
                  onChildTap: (child) {
                    ChildrenNavigation.openChildProfile(
                      context,
                      child: child,
                    );
                  },
                  onAddChildTap: () {
                    _showAddChildBottomSheet(context, childrenList);
                  },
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

  void _showAddChildBottomSheet(BuildContext context, List<ChildModel> currentChildren) {
    final formKey = GlobalKey<FormState>();
    final nameController = TextEditingController();
    final detailsController = TextEditingController();
    DateTime? selectedDate;
    String selectedGender = 'أنثى';
    String selectedDiagnosis = 'توحد';
    bool isLoading = false;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(24),
                  topRight: Radius.circular(24),
                ),
              ),
              padding: EdgeInsets.only(
                top: 20,
                left: 20,
                right: 20,
                bottom: MediaQuery.of(context).viewInsets.bottom + 20,
              ),
              child: Form(
                key: formKey,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Center(
                        child: Container(
                          width: 48,
                          height: 4,
                          decoration: BoxDecoration(
                            color: Colors.grey[300],
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        'إضافة طفل جديد',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 20),
                      TextFormField(
                        controller: nameController,
                        textAlign: TextAlign.right,
                        decoration: InputDecoration(
                          hintText: 'الاسم الكامل للطفل',
                          filled: true,
                          fillColor: Colors.grey[50],
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'يرجى إدخال اسم الطفل';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      InkWell(
                        onTap: () async {
                          final date = await showDatePicker(
                            context: context,
                            initialDate: DateTime(2018),
                            firstDate: DateTime(2000),
                            lastDate: DateTime.now(),
                          );
                          if (date != null) {
                            setState(() => selectedDate = date);
                          }
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                          decoration: BoxDecoration(
                            color: Colors.grey[50],
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Icon(Icons.calendar_today, color: AppColors.primary, size: 20),
                              Text(
                                selectedDate == null
                                    ? 'تاريخ الميلاد'
                                    : '${selectedDate!.year}-${selectedDate!.month.toString().padLeft(2, '0')}-${selectedDate!.day.toString().padLeft(2, '0')}',
                                style: TextStyle(
                                  color: selectedDate == null ? Colors.grey[600] : AppColors.textPrimary,
                                  fontSize: 15,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      DropdownButtonFormField<String>(
                        value: selectedGender,
                        alignment: AlignmentDirectional.centerEnd,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: Colors.grey[50],
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                        ),
                        items: const [
                          DropdownMenuItem(value: 'ذكر', child: Text('ذكر')),
                          DropdownMenuItem(value: 'أنثى', child: Text('أنثى')),
                        ],
                        onChanged: (val) {
                          if (val != null) setState(() => selectedGender = val);
                        },
                      ),
                      const SizedBox(height: 16),
                      DropdownButtonFormField<String>(
                        value: selectedDiagnosis,
                        alignment: AlignmentDirectional.centerEnd,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: Colors.grey[50],
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                        ),
                        items: const [
                          DropdownMenuItem(value: 'توحد', child: Text('توحد')),
                          DropdownMenuItem(value: 'صعوبات التنسيق الحركي', child: Text('صعوبات التنسيق الحركي')),
                          DropdownMenuItem(value: 'اعاقة عقلية', child: Text('اعاقة عقلية')),
                          DropdownMenuItem(value: 'تشتت الانتباه وفرط الحركة', child: Text('تشتت الانتباه وفرط الحركة')),
                        ],
                        onChanged: (val) {
                          if (val != null) setState(() => selectedDiagnosis = val);
                        },
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: detailsController,
                        textAlign: TextAlign.right,
                        maxLines: 2,
                        decoration: InputDecoration(
                          hintText: 'تفاصيل التشخيص (اختياري)',
                          filled: true,
                          fillColor: Colors.grey[50],
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                        ),
                      ),
                      const SizedBox(height: 24),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        onPressed: isLoading
                            ? null
                            : () async {
                                if (!formKey.currentState!.validate()) return;
                                if (selectedDate == null) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text('يرجى تحديد تاريخ الميلاد')),
                                  );
                                  return;
                                }

                                setState(() => isLoading = true);

                                // Dynamic parentId and specialistId resolving
                                final tokenStorage = context.read<TokenStorage>();
                                final parentId = tokenStorage.getParentId() ?? 3;
                                
                                // Retrieve specialistId from user's other children if available, else default to 2
                                int specialistId = 2;
                                for (final c in currentChildren) {
                                  if (c.specialistId != null) {
                                    specialistId = c.specialistId!;
                                    break;
                                  }
                                }

                                final success = await context.read<ChildrenCubit>().addChild(
                                  fullName: nameController.text.trim(),
                                  dateOfBirth: selectedDate!,
                                  gender: selectedGender,
                                  diagnosisType: selectedDiagnosis,
                                  diagnosisDetails: detailsController.text.trim(),
                                  specialistId: specialistId,
                                  parentId: parentId,
                                );

                                if (success) {
                                  Navigator.pop(context);
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text('تم إضافة الطفل بنجاح')),
                                  );
                                } else {
                                  setState(() => isLoading = false);
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text('فشل في إضافة الطفل، يرجى المحاولة لاحقاً')),
                                  );
                                }
                              },
                        child: isLoading
                            ? const SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                              )
                            : const Text(
                                'حفظ البيانات',
                                style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                              ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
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
