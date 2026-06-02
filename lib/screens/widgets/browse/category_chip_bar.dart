import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:movies_app/common/theme/app_color.dart';
import 'package:movies_app/common/theme/text_style.dart';

class CategoryChipBar extends StatelessWidget {
  final List<String> categories;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  const CategoryChipBar({
    super.key,
    required this.categories,
    required this.selectedIndex,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        separatorBuilder: (_, __) => const Gap(10),
        itemBuilder: (context, index) {
          final isSelected = index == selectedIndex;
          return GestureDetector(
            onTap: () => onSelected(index),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
              decoration: BoxDecoration(
                color: isSelected ? AppColor.btncolor : Colors.transparent,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: AppColor.chipBorder,
                  width: isSelected ? 0 : 1,
                ),
              ),
              child: Center(
                child: Text(
                  categories[index],
                  style: AppTextStyle.style14w500.copyWith(
                    color: isSelected ? AppColor.blackcolor : AppColor.btncolor,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
