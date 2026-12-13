import 'package:evently_project/l10n/app_localizations.dart';
import 'package:evently_project/core/constant/app_category.dart';
import 'package:evently_project/modules/event/model/event_model.dart';
import 'package:evently_project/modules/event/provider/event_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class EditEventScreen extends StatelessWidget {
  const EditEventScreen({super.key, required this.event});

  final EventModel event;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final category = categories.firstWhere(
          (element) => element.id == event.categoryId,
    );
    final catIndex = categories.indexOf(category);
    final theme = Theme.of(context);

    return ChangeNotifierProvider(
      create: (_) {
        final provider = EventProvider();
        provider.category = category;
        provider.tabIndex = catIndex;
        provider.titleController.text = event.title;
        provider.descController.text = event.desc;
        return provider;
      },
      builder: (context, child) {
        final provider = Provider.of<EventProvider>(context);
        return Scaffold(
          appBar: AppBar(
            leading: IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(
                Directionality.of(context) == TextDirection.RTL
                    ? Icons.arrow_forward_ios_rounded
                    : Icons.arrow_back_ios_new_rounded,
                color: theme.primaryColorLight,
              ),
              style: ElevatedButton.styleFrom(
                fixedSize: const Size(32, 32),
                iconSize: 24,
                backgroundColor: theme.primaryColorDark,
                side: BorderSide(color: theme.dividerColor),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
            title: Text(
              localizations.editEventScreenTitle,
              style: theme.textTheme.titleMedium!.copyWith(
                color: theme.secondaryHeaderColor,
              ),
            ),
            centerTitle: true,
          ),
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 16.h),
                Container(
                  width: double.infinity,
                  height: 193.h,
                  decoration: BoxDecoration(
                    border: Border.all(color: theme.dividerColor),
                    borderRadius: BorderRadius.circular(16.r),
                    image: DecorationImage(
                      image: AssetImage(provider.category.image),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                DefaultTabController(
                  length: categories.length,
                  initialIndex: catIndex,
                  child: TabBar(
                    onTap: provider.changeIndex,
                    indicatorColor: Colors.transparent,
                    tabAlignment: TabAlignment.start,
                    labelPadding: EdgeInsets.symmetric(
                      horizontal: 4.w,
                      vertical: 16.h,
                    ),
                    dividerColor: Colors.transparent,
                    isScrollable: true,
                    tabs: categories.map((item) {
                      final index = categories.indexOf(item);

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
                                item.icon,
                                color: index == provider.tabIndex
                                    ? theme.primaryColorDark
                                    : theme.primaryColor,
                              ),
                              SizedBox(width: 8.w),
                              Text(
                                item.localizedName(localizations),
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
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        localizations.eventTitleLabel,
                        style: theme.textTheme.titleLarge!.copyWith(
                          fontSize: 16.sp,
                        ),
                      ),
                      SizedBox(height: 8.h),
                      TextFormField(
                        controller: provider.titleController,
                        decoration: InputDecoration(
                          hintText: localizations.eventTitleHint,
                        ),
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
                          decoration: InputDecoration(
                            hintText: localizations.eventDescriptionHint,
                          ),
                        ),
                      ),
                      SizedBox(height: 16.h),
                      Expanded(
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Icon(
                                  Icons.date_range,
                                  color: theme.primaryColor,
                                ),
                                SizedBox(width: 8.w),
                                Text(
                                  localizations.eventDateLabel,
                                  style: theme.textTheme.titleLarge!.copyWith(
                                    fontSize: 16.sp,
                                  ),
                                ),
                                const Spacer(),
                                InkWell(
                                  onTap: () {
                                    provider.changeDate(context);
                                  },
                                  child: Text(
                                    DateFormat(
                                      'dd / MM / yyyy',
                                      Localizations.localeOf(context).toString(),
                                    ).format(provider.selectedDate ?? DateTime.parse(event.date)),
                                    style: theme.textTheme.titleMedium!
                                        .copyWith(
                                      fontSize: 16.sp,
                                      decoration:
                                      TextDecoration.underline,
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
                                const Spacer(),
                                InkWell(
                                  onTap: () {
                                    provider.changeTime(context);
                                  },
                                  child: Text(
                                    provider.selectedTime?.format(context) ??
                                        event.time,
                                    style: theme.textTheme.titleMedium!
                                        .copyWith(
                                      fontSize: 16.sp,
                                      decoration:
                                      TextDecoration.underline,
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
                                provider.updateEvent(event, context);
                              }
                                  : null,
                              child: Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: Center(
                                  child: provider.isLoading
                                      ? const CircularProgressIndicator()
                                      : Text(localizations.updateEventButton),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
