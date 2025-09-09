import 'package:evently_hti_sun/core/resources/assets_manager.dart';
import 'package:evently_hti_sun/core/resources/colors_manager.dart';
import 'package:evently_hti_sun/features/main_layout/profile/drop_down_menu_item.dart';
import 'package:evently_hti_sun/l10n/app_localizations.dart';
import 'package:evently_hti_sun/providers/language_provider.dart';
import 'package:evently_hti_sun/providers/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ProfileTab extends StatelessWidget {
  ProfileTab({super.key});

  AppLocalizations? appLocalizations;

  @override
  Widget build(BuildContext context) {
    appLocalizations = AppLocalizations.of(context);
    var themeProvider = Provider.of<ThemeProvider>(context);
    var languageProvider = Provider.of<LanguageProvider>(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: EdgeInsets.all(16),
          width: double.infinity,
          decoration: BoxDecoration(
            color: ColorsManager.blue,

            borderRadius: BorderRadius.only(bottomLeft: Radius.circular(44)),
          ),
          child: SafeArea(
            top: true,
            bottom: false,

            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(ImageAssets.profileImage),
                SizedBox(width: 16.w),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Muhammed Saad",
                      style: GoogleFonts.inter(
                        fontSize: 24.sp,
                        fontWeight: FontWeight.bold,
                        color: ColorsManager.white,
                      ),
                    ),
                    Text(
                      "moo@gmail.com",
                      style: GoogleFonts.inter(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                        color: ColorsManager.white,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: 24.h),
        DropDownMenuItem(
          onChange: (newTheme) {
            themeProvider.changeAppTheme(
              newTheme == appLocalizations!.light ? ThemeMode.light : ThemeMode.dark,
            );
          },
          label: appLocalizations!.theme,
          selectedItem:
              themeProvider.isDarkEnabled
                  ? appLocalizations!.dark
                  : appLocalizations!.light,

          menuItems: [appLocalizations!.light, appLocalizations!.dark],
        ),
        SizedBox(height: 16.h),
        DropDownMenuItem(
          onChange: (newLang) {
            languageProvider.changeAppLang(newLang == "English" ? "en" : "ar");
          },
          label: "Language",
          selectedItem: languageProvider.isEnglishEnabled ? "English": "Arabic",
          menuItems: ["English", "Arabic"],
        ),
        Spacer(flex: 6),
        Container(
          margin: EdgeInsets.symmetric(horizontal: 16),
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              padding: REdgeInsets.symmetric(vertical: 16, horizontal: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16.r),
              ),
              backgroundColor: ColorsManager.red,
              foregroundColor: ColorsManager.white,
            ),
            onPressed: () {},
            child: Row(
              children: [
                Icon(Icons.logout),
                SizedBox(width: 8),
                Text(appLocalizations!.logout),
              ],
            ),
          ),
        ),
        Spacer(flex: 4),
      ],
    );
  }
}
