import 'package:flutter/material.dart';
import 'add_child_card.dart';
import 'empty_child_card.dart';

class ChildrenGrid extends StatelessWidget {
  final VoidCallback onAddChildTap;
  final int gridItemCount;

  const ChildrenGrid({
    super.key,
    required this.onAddChildTap,
    this.gridItemCount = 3,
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
        itemCount: gridItemCount,
        itemBuilder: (context, index) {
          if (index == 0) {
            return AddChildCard(onTap: onAddChildTap);
          }
          return const EmptyChildCard();
        },
      ),
    );
  }
}
