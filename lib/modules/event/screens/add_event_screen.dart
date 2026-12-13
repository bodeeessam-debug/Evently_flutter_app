import 'package:evently_project/l10n/app_localizations.dart';
import 'package:evently_project/modules/event/model/event_model.dart';
import 'package:evently_project/modules/event/provider/event_provider.dart';
import 'package:evently_project/modules/event/services/event_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../core/constant/app_category.dart';

class AddEventScreen extends StatefulWidget {
  const AddEventScreen({super.key});

  @override
  State<AddEventScreen> createState() => _AddEventScreenState();
}

class _AddEventScreenState extends State<AddEventScreen> {
  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    var theme = Theme.of(context);
    return ChangeNotifierProvider(
      create: (context) => EventProvider(),
      child: Scaffold(
        appBar: AppBar(title: Text(localizations.addEventScreenTitle), centerTitle: true),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Consumer<EventProvider>(
              builder: (context, provider, child) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16.r),
                      child: Image.asset(
                        provider.category.image,
                        width: 343.w,
                        height: 193.h,
                      ),
                    ),
                    SizedBox(height: 8.h),

                    DefaultTabController(
                      length: categories.length,
                      child: TabBar(
                        onTap: provider.changeIndex,
                        indicatorColor: Colors.transparent,
                        tabAlignment: TabAlignment.start,
                        labelPadding: EdgeInsets.symmetric(
                          horizontal: 4.w,
                          vertical: 24.h,
                        ),
                        dividerColor: Colors.transparent,
                        isScrollable: true,
                        tabs: categories.map((e) {
                          int index = categories.indexOf(e);
                          return Tab(
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                vertical: 8.h,
                                horizontal: 16.w,
                              ),
                              decoration: BoxDecoration(
                                color: index == provider.tabIndex
                                    ? theme.primaryColor
                                    : theme.primaryColorDark,
                                borderRadius: BorderRadius.circular(16.r),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    e.icon,
                                    color: index == provider.tabIndex
                                        ? theme.primaryColorDark
                                        : theme.primaryColor,
                                  ),
                                  SizedBox(width: 8.w),
                                  Text(
                                    e.localizedName(localizations),
                                    style: TextStyle(
                                      color: index == provider.tabIndex
                                          ? theme.primaryColorDark
                                          : theme.primaryColor,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                    SizedBox(height: 16.h),
                    Text(
                      localizations.eventTitleLabel,
                      style: theme.textTheme.titleLarge!.copyWith(
                        fontSize: 16.sp,
                      ),
                    ),
                    SizedBox(height: 8.h),

                    TextFormField(
                      controller: provider.titleController,
                      decoration: InputDecoration(hintText: localizations.eventTitleHint),
                    ),
                    SizedBox(height: 16.h),
                    Text(
                      localizations.eventDescriptionLabel,
                      style: theme.textTheme.titleLarge!.copyWith(
                        fontSize: 16.sp,
                      ),
                    ),
                    SizedBox(height: 8.h),

                    SizedBox(
                      height: 168.h,
                      child: TextFormField(
                        controller: provider.descController,
                        minLines: null,
                        maxLines: null,
                        expands: true,
                        textAlignVertical: TextAlignVertical.top,
                        decoration: InputDecoration(hintText: localizations.eventDescriptionHint),
                      ),
                    ),
                    SizedBox(height: 16.h),
                    Row(
                      children: [
                        Icon(Icons.date_range, color: theme.primaryColor),
                        SizedBox(width: 8.w),
                        Text(
                          localizations.eventDateLabel,
                          style: theme.textTheme.titleLarge!.copyWith(
                            fontSize: 16.sp,
                          ),
                        ),
                        Spacer(),
                        InkWell(
                          onTap: () {
                            provider.changeDate(context);
                          },
                          child: Text(
                            provider.selectedDate == null
                                ? localizations.chooseEventDate
                                : DateFormat("dd / MM / yyyy", Localizations.localeOf(context).toString())
                                .format(provider.selectedDate!),
                            style: theme.textTheme.titleMedium!.copyWith(
                              fontSize: 16.sp,
                              decoration: TextDecoration.underline,
                              decorationColor: theme.primaryColor,
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 8.h),

                    Row(
                      children: [
                        Icon(Icons.timer, color: theme.primaryColor),
                        SizedBox(width: 8.w),
                        Text(
                          localizations.eventTimeLabel,
                          style: theme.textTheme.titleLarge!.copyWith(
                            fontSize: 16.sp,
                          ),
                        ),
                        Spacer(),
                        InkWell(
                          onTap: () {
                            provider.changeTime(context);
                          },
                          child: Text(
                            provider.selectedTime == null
                                ? localizations.chooseEventTime
                                : provider.selectedTime!.format(context),
                            style: theme.textTheme.titleMedium!.copyWith(
                              fontSize: 16.sp,
                              decoration: TextDecoration.underline,
                              decorationColor: theme.primaryColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 8.h),
                    ElevatedButton(
                      onPressed: !provider.isLoading
                          ? () {
                        provider.addEvent(context);
                      }
                          : null,
                      child: Center(
                        child: provider.isLoading
                            ? CircularProgressIndicator()
                            : Text(localizations.addEventButton),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
