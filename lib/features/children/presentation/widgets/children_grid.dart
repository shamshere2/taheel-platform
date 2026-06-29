import 'package:flutter/material.dart';
import 'add_child_card.dart';
import 'child_grid_card.dart';
import '../../models/child_model.dart';

class ChildrenGrid extends StatelessWidget {
  final VoidCallback onAddChildTap;
  final List<ChildModel> children;
  final ValueChanged<ChildModel> onChildTap;

  const ChildrenGrid({
    super.key,
    required this.onAddChildTap,
    required this.children,
    required this.onChildTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.95,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
        ),
        itemCount: children.length + 1,
        itemBuilder: (context, index) {
          if (index == 0) {
            return AddChildCard(onTap: onAddChildTap);
          }
          final child = children[index - 1];
          return ChildGridCard(
            child: child,
            onTap: () => onChildTap(child),
          );
        },
      ),
    );
  }
}
