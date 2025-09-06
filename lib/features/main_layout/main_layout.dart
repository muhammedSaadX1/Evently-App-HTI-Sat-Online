import 'package:evently_hti_sun/core/resources/colors_manager.dart';
import 'package:evently_hti_sun/core/resources/routes_manager.dart';
import 'package:evently_hti_sun/features/main_layout/favourite/favourite_tab.dart';
import 'package:evently_hti_sun/features/main_layout/home/home_tab.dart';
import 'package:evently_hti_sun/features/main_layout/map/map_tab.dart';
import 'package:evently_hti_sun/features/main_layout/profile/profile_tab.dart';
import 'package:evently_hti_sun/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class MainLayout extends StatefulWidget {
  MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int selectedIndex = 0;

  List<Widget> tabs = [HomeTab(), MapTab(), FavouriteTab(), ProfileTab()];
late AppLocalizations? appLocalizations;
  @override
  Widget build(BuildContext context) {
     appLocalizations = AppLocalizations.of(context);

    return Scaffold(
      extendBody: true,
      body: tabs[selectedIndex],
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: _buildFab(),
      bottomNavigationBar: _buildBottomAppBar(),
    );
  }

  Widget _buildFab() {
    return FloatingActionButton(onPressed: () {
      Navigator.pushNamed(context, RoutesManager.createEvent);
    }, child: Icon(Icons.add));
  }

  BottomAppBar _buildBottomAppBar() {
    return BottomAppBar(
      notchMargin: 8,
      child: BottomNavigationBar(
        onTap: _onTap,
        items: [
          BottomNavigationBarItem(
            icon: Icon(_isSelected(0) ? Icons.home : Icons.home_outlined),
            label: appLocalizations!.home,
          ),
          BottomNavigationBarItem(
            icon: Icon(
              _isSelected(1) ? Icons.location_on : Icons.location_on_outlined,
            ),
            label: appLocalizations!.map,
          ),
          BottomNavigationBarItem(
            icon: Icon(_isSelected(2) ? Icons.favorite : Icons.favorite_border),
            label: appLocalizations!.favourite,
          ),
          BottomNavigationBarItem(
            icon: Icon(_isSelected(3) ? Icons.person : Icons.person_2_outlined),
            label: appLocalizations!.profile,
          ),
        ],
      ),
    );
  }

  void _onTap(int newIndex) {
    setState(() {
      selectedIndex = newIndex;
    });
  }

  bool _isSelected(int index) {
    return selectedIndex == index;
  }
}
