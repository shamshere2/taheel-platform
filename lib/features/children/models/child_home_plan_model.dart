class HomeTask {
  final String id;
  final String title;
  final String description;
  final String duration;
  bool isCompleted;

  HomeTask({
    required this.id,
    required this.title,
    required this.description,
    required this.duration,
    this.isCompleted = false,
  });
}

class ChildHomePlanModel {
  final String id;
  final String name;
  final int age;
  final String status;
  final String planTitle;
  final String planSubtitle;
  final List<HomeTask> tasks;

  int get completedTasksCount =>
      tasks.where((task) => task.isCompleted).length;

  int get totalTasksCount => tasks.length;

  double get progressFraction =>
      totalTasksCount == 0 ? 0 : completedTasksCount / totalTasksCount;

  ChildHomePlanModel({
    required this.id,
    required this.name,
    required this.age,
    required this.status,
    required this.planTitle,
    required this.planSubtitle,
    required this.tasks,
  });

  factory ChildHomePlanModel.demo() {
    return ChildHomePlanModel(
      id: '1',
      name: 'أسامة أحمد',
      age: 6,
      status: 'ممتاز',
      planTitle: 'خطة العلاج المنزلي',
      planSubtitle: 'تنمية المهارات الحركية والتوازن',
      tasks: [
        HomeTask(
          id: '1',
          title: 'المشي على خط مستقيم',
          description: 'من خلال الأنشطة المنزلية',
          duration: '15 دقيقة يومياً',
          isCompleted: true,
        ),
        HomeTask(
          id: '2',
          title: 'القفز المتوازن',
          description: 'باستخدام الوسائد الناعمة',
          duration: '10 دقائق يومياً',
          isCompleted: true,
        ),
        HomeTask(
          id: '3',
          title: 'تمرين اليدين',
          description: 'تحريك الكرات الإسفنجية',
          duration: '5 دقائق يومياً',
          isCompleted: true,
        ),
        HomeTask(
          id: '4',
          title: 'تمرين التوازن',
          description: 'الوقوف على قدم واحدة',
          duration: '5 دقائق يومياً',
          isCompleted: false,
        ),
        HomeTask(
          id: '5',
          title: 'تمرين التنسيق',
          description: 'رمي واستقبال الكرة',
          duration: '10 دقائق يومياً',
          isCompleted: false,
        ),
      ],
    );
  }
}
