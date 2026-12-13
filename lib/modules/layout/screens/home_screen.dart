import 'package:evently_project/modules/event/screens/event_detail_screen.dart';
import 'package:evently_project/l10n/app_localizations.dart';
import 'package:evently_project/core/constant/app_category.dart';
import 'package:evently_project/modules/event/model/event_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../core/app_provider/app_provider.dart';
import '../services/layout_service.dart';
import '../widgets/event_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int tabIndex = 0;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    var theme = Theme.of(context);
    var provider = Provider.of<AppProvider>(context);
    var user = FirebaseAuth.instance.currentUser!;
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(localizations.homeWelcomeBack),
                      Text(
                        "${user.displayName}",
                        style: theme.textTheme.bodyLarge!.copyWith(
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                          color: theme.secondaryHeaderColor,
                        ),
                      ),
                    ],
                  ),
                ),
                Image.asset(
                  provider.themeMode == ThemeMode.light
                      ? "assets/images/sun.png"
                      : "assets/images/moon.png",
                  width: 26.w,
                  color: theme.primaryColor,
                ),
                SizedBox(width: 8.w),
                Container(
                  height: 34.h,
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8.r),
                    color: theme.primaryColor,
                  ),
                  child: Center(
                    child: Text(
                      provider.langCode.toUpperCase(),
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            DefaultTabController(
              length: categories.length + 1,
              child: TabBar(
                onTap: (value) {
                  tabIndex = value;
                  setState(() {});
                },
                indicatorColor: Colors.transparent,
                tabAlignment: TabAlignment.start,
                labelPadding: EdgeInsets.symmetric(
                  horizontal: 4.w,
                  vertical: 24.h,
                ),
                dividerColor: Colors.transparent,
                isScrollable: true,
                tabs: [
                  Tab(
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        vertical: 8.h,
                        horizontal: 16.w,
                      ),
                      decoration: BoxDecoration(
                        color: tabIndex == 0
                            ? theme.primaryColor
                            : theme.primaryColorDark,
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.menu,
                            color: tabIndex == 0
                                ? theme.primaryColorDark
                                : theme.primaryColor,
                          ),
                          SizedBox(width: 8.w),
                          Text(
                            localizations.eventCategoryAll,
                            style: TextStyle(
                              color: tabIndex == 0
                                  ? theme.primaryColorDark
                                  : theme.primaryColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  ...categories.map((e) {
                    int index = categories.indexOf(e) + 1;
                    return Tab(
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          vertical: 8.h,
                          horizontal: 16.w,
                        ),
                        decoration: BoxDecoration(
                          color: tabIndex == index
                              ? theme.primaryColor
                              : theme.primaryColorDark,
                          borderRadius: BorderRadius.circular(16.r),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              e.icon,
                              color: index == tabIndex
                                  ? theme.primaryColorDark
                                  : theme.primaryColor,
                            ),
                            SizedBox(width: 8.w),
                            Text(
                              e.localizedName(localizations),
                              style: TextStyle(
                                color: index == tabIndex
                                    ? theme.primaryColorDark
                                    : theme.primaryColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ],
              ),
            ),
            StatefulBuilder(
              builder: (context, update) {
                return FutureBuilder(
                  future: LayoutService().getEvents(
                    tabIndex == 0 ? "all" : categories[tabIndex - 1].id,
                  ),
                  builder: (context, snapshot) {
                    debugPrint(
                      'tab=$tabIndex state=${snapshot.connectionState} '
                          'hasData=${snapshot.hasData} count=${snapshot.data?.length}',
                    );
                    if (snapshot.hasData) {
                      var events = snapshot.data ?? [];
                      return Expanded(
                        child: RefreshIndicator(
                          onRefresh: () async {
                            update(() {});
                          },

                          child: ListView.separated(
                            itemBuilder: (context, index) {
                              // var event = EventModel.fromJson(
                              //   events[index].data(),
                              // );
                              final event = events[index];
                              return InkWell(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => EventDetailsScreen(event: event),
                                    ),
                                  );
                                },
                                child: EventWidget(
                                  update: update,
                                  theme: theme,
                                  event: event,
                                ),
                              );
                            },
                            separatorBuilder: (context, index) {
                              return SizedBox(height: 8.h);
                            },
                            itemCount: events.length,
                          ),
                        ),
                      );
                    } else if (snapshot.hasError) {
                      return Center(child: Text(localizations.eventListLoadFailed));
                    } else {
                      return Center(child: CircularProgressIndicator());
                    }
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
