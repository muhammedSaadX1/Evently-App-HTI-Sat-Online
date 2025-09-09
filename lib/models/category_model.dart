import 'package:evently_hti_sun/core/resources/assets_manager.dart';
import 'package:evently_hti_sun/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class CategoryModel {
  String id;
  String name;
  IconData icon;
  String imagePath;

  CategoryModel(
      {required this.id, required this.name, required this.icon, required this.imagePath});

  static List<CategoryModel> getCategoriesWithAll(BuildContext context){
    AppLocalizations appLocalizations = AppLocalizations.of(context)!;
    return  [
      CategoryModel(id: "0", name: appLocalizations.all, icon: Icons.all_inclusive_rounded, imagePath: ""),
      CategoryModel(id: "1", name: appLocalizations.sports, icon: Icons.sports_football_rounded, imagePath: ""),
      CategoryModel(id: "2", name: appLocalizations.birthday, icon: Icons.cake_rounded, imagePath: ""),
      CategoryModel(id: "3", name: appLocalizations.meeting, icon: Icons.laptop_mac_rounded, imagePath: ImageAssets.meeting),
      CategoryModel(id: "4", name:appLocalizations.gaming, icon: Icons.gamepad_rounded, imagePath: ""),
      CategoryModel(id: "5", name: appLocalizations.eating, icon: Icons.local_pizza_rounded, imagePath: ""),
      CategoryModel(id: "6", name: appLocalizations.holiday, icon: Icons.holiday_village_rounded, imagePath: ""),
      CategoryModel(id: "7", name: appLocalizations.exhibition, icon: Icons.water_drop_rounded, imagePath: ""),
      CategoryModel(id: "8", name: appLocalizations.workshop, icon: Icons.work_history_sharp, imagePath: ""),
      CategoryModel(id: "9", name: appLocalizations.bookclub, icon: Icons.book_rounded, imagePath: ""),
    ];
  }

  static List<CategoryModel> getCategories(BuildContext context){
    AppLocalizations appLocalizations = AppLocalizations.of(context)!;

    return  [
      CategoryModel(id: "0", name: appLocalizations.all, icon: Icons.all_inclusive_rounded, imagePath: ""),
      CategoryModel(id: "1", name: appLocalizations.sports, icon: Icons.sports_football_rounded, imagePath: ""),
      CategoryModel(id: "2", name: appLocalizations.birthday, icon: Icons.cake_rounded, imagePath: ""),
      CategoryModel(id: "3", name: appLocalizations.meeting, icon: Icons.laptop_mac_rounded, imagePath: ImageAssets.meeting),
      CategoryModel(id: "4", name:appLocalizations.gaming, icon: Icons.gamepad_rounded, imagePath: ""),
      CategoryModel(id: "5", name: appLocalizations.eating, icon: Icons.local_pizza_rounded, imagePath: ""),
      CategoryModel(id: "6", name: appLocalizations.holiday, icon: Icons.holiday_village_rounded, imagePath: ""),
      CategoryModel(id: "7", name: appLocalizations.exhibition, icon: Icons.water_drop_rounded, imagePath: ""),
      CategoryModel(id: "8", name: appLocalizations.workshop, icon: Icons.work_history_sharp, imagePath: ""),
      CategoryModel(id: "9", name: appLocalizations.bookclub, icon: Icons.book_rounded, imagePath: ""),
    ];
  }

  // static List<CategoryModel> categoriesWithAll = [
  //   CategoryModel(id: "0", name: "All", icon: Icons.all_inclusive_rounded, imagePath: ""),
  //   CategoryModel(id: "1", name: "Sports", icon: Icons.sports_football_rounded, imagePath: ""),
  //   CategoryModel(id: "2", name: "Birthday", icon: Icons.cake_rounded, imagePath: ""),
  //   CategoryModel(id: "3", name: "Meeting", icon: Icons.laptop_mac_rounded, imagePath: ImageAssets.meeting),
  //   CategoryModel(id: "4", name: "Gaming", icon: Icons.gamepad_rounded, imagePath: ""),
  //   CategoryModel(id: "5", name: "Eating", icon: Icons.local_pizza_rounded, imagePath: ""),
  //   CategoryModel(id: "6", name: "Holiday", icon: Icons.holiday_village_rounded, imagePath: ""),
  //   CategoryModel(id: "7", name: "Exhibition", icon: Icons.water_drop_rounded, imagePath: ""),
  //   CategoryModel(id: "8", name: "Workshop", icon: Icons.work_history_sharp, imagePath: ""),
  //   CategoryModel(id: "9", name: "BookClub", icon: Icons.book_rounded, imagePath: ""),
  // ];
  // static List<CategoryModel> categories = [
  //   CategoryModel(id: "1", name: "Sports", icon: Icons.sports_football_rounded, imagePath: ""),
  //   CategoryModel(id: "2", name: "Birthday", icon: Icons.cake_rounded, imagePath: ""),
  //   CategoryModel(id: "3", name: "Meeting", icon: Icons.laptop_mac_rounded, imagePath: ImageAssets.meeting),
  //   CategoryModel(id: "4", name: "Gaming", icon: Icons.gamepad_rounded, imagePath: ""),
  //   CategoryModel(id: "5", name: "Eating", icon: Icons.local_pizza_rounded, imagePath: ""),
  //   CategoryModel(id: "6", name: "Holiday", icon: Icons.holiday_village_rounded, imagePath: ""),
  //   CategoryModel(id: "7", name: "Exhibition", icon: Icons.water_drop_rounded, imagePath: ""),
  //   CategoryModel(id: "8", name: "Workshop", icon: Icons.work_history_sharp, imagePath: ""),
  //   CategoryModel(id: "9", name: "BookClub", icon: Icons.book_rounded, imagePath: ""),
  // ];

}