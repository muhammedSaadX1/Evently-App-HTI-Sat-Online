import 'package:evently_hti_sun/core/widgets/custom_tab_item.dart'
    show CustomTabItem;
import 'package:evently_hti_sun/models/category_model.dart';
import 'package:flutter/material.dart';

import '../resources/colors_manager.dart';

class CustomTabBar extends StatefulWidget {
  const CustomTabBar({
    super.key,
    required this.categories,
    required this.selectedBgColor,
    required this.selectedFgColor,
    required this.unSelectedBgColor,
    required this.unSelectedFgColor,

  });

  final List<CategoryModel> categories;
  final Color selectedBgColor;
  final Color unSelectedBgColor;
  final Color selectedFgColor;
  final Color unSelectedFgColor;


  @override
  State<CustomTabBar> createState() => _CustomTabBarState();
}

class _CustomTabBarState extends State<CustomTabBar> {
  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: widget.categories.length,
      child: TabBar(
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        tabAlignment: TabAlignment.start,
        indicatorColor: Colors.transparent,
        isScrollable: true,
        tabs:
            widget.categories
                .map(
                  (category) => CustomTabItem(
                    category: category,
                    isSelected:
                       widget.categories.indexOf(category) ==
                        selectedIndex,
                    selectedBgColor:widget.selectedBgColor,
                    selectedFgColor: widget.selectedFgColor,
                    unSelectedBgColor: widget.unSelectedBgColor,
                    unSelectedFgColor: widget.unSelectedFgColor,
                  ),
                )
                .toList(),
      ),
    );
  }
}
