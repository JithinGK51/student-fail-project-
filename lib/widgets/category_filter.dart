import 'package:flutter/material.dart';
import 'package:vvfgc_student_app/utils/constants.dart';

class CategoryFilter extends StatefulWidget {
  final List<String> categories;
  final String? selectedCategory;
  final Function(String?) onCategoryChanged;
  final bool showAllOption;

  const CategoryFilter({
    super.key,
    required this.categories,
    this.selectedCategory,
    required this.onCategoryChanged,
    this.showAllOption = true,
  });

  @override
  State<CategoryFilter> createState() => _CategoryFilterState();
}

class _CategoryFilterState extends State<CategoryFilter> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount:
            widget.showAllOption
                ? widget.categories.length + 1
                : widget.categories.length,
        itemBuilder: (context, index) {
          final isAllOption = widget.showAllOption && index == 0;
          final category =
              isAllOption
                  ? 'All'
                  : widget.categories[index - (widget.showAllOption ? 1 : 0)];
          final isSelected =
              isAllOption
                  ? widget.selectedCategory == null
                  : widget.selectedCategory == category;

          return Padding(
            padding: EdgeInsets.only(
              left: index == 0 ? 0 : 8,
              right:
                  index ==
                          (widget.showAllOption
                              ? widget.categories.length
                              : widget.categories.length - 1)
                      ? 0
                      : 0,
            ),
            child: FilterChip(
              label: Text(
                category,
                style: TextStyle(
                  color: isSelected ? Colors.white : AppColors.text,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                ),
              ),
              selected: isSelected,
              onSelected: (selected) {
                if (selected) {
                  final selectedCategory = isAllOption ? null : category;
                  widget.onCategoryChanged(selectedCategory);
                }
              },
              backgroundColor: Colors.white,
              selectedColor: AppColors.primary,
              checkmarkColor: Colors.white,
              side: BorderSide(
                color: isSelected ? AppColors.primary : AppColors.border,
                width: 1,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            ),
          );
        },
      ),
    );
  }
}
