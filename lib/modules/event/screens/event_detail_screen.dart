import 'package:evently_project/core/constant/app_category.dart';
import 'package:evently_project/core/service/toast_app.dart';
import 'package:evently_project/l10n/app_localizations.dart';
import 'package:evently_project/modules/event/model/event_model.dart';
import 'package:evently_project/modules/event/screens/edit_event_screen.dart';
import 'package:evently_project/modules/event/services/event_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

class EventDetailsScreen extends StatelessWidget {
  const EventDetailsScreen({super.key, required this.event});

  final EventModel event;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final localizations = AppLocalizations.of(context)!;
    final category = categories.firstWhere(
      (element) => element.id == event.categoryId,
    );
    final date = DateFormat(
      'dd MMMM',
      Localizations.localeOf(context).toString(),
    ).format(DateTime.parse(event.date));
    final actionStyle = ElevatedButton.styleFrom(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
      side: BorderSide(color: theme.dividerColor),
      backgroundColor: theme.primaryColorDark,
      foregroundColor: theme.primaryColorLight,
    );

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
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
          localizations.eventDetailsScreenTitle,
          style: theme.textTheme.titleMedium!.copyWith(
            color: theme.secondaryHeaderColor,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton.outlined(
            tooltip: localizations.editEventTooltip,
            style: actionStyle,
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => EditEventScreen(event: event),
                ),
              );
            },
            icon: Icon(Icons.edit_outlined, color: theme.primaryColor),
          ),
          IconButton.outlined(
            tooltip: localizations.deleteEventTooltip,
            style: actionStyle,
            onPressed: () async {
              try {
                await EventService().deleteEvent(event.id);
              } catch (error) {
                debugPrint('Delete event failed: $error');
                if (!context.mounted) return;
                ToastApp.show(
                  context: context,
                  title: AppLocalizations.of(context)!.eventDeleteFailed,
                );
                return;
              }

              if (!context.mounted) return;
              ToastApp.show(
                context: context,
                title: AppLocalizations.of(context)!.eventDeletedSuccessfully,
              );
              Navigator.pop(context, true);
            },
            icon: const Icon(Icons.delete_outline, color: Colors.red),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 16.h),
            Container(
              width: 343.w,
              height: 193.h,
              decoration: BoxDecoration(
                border: Border.all(color: theme.dividerColor),
                borderRadius: BorderRadius.circular(16.r),
                image: DecorationImage(
                  image: AssetImage(category.image),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(height: 16.h),
            Text(
              event.title,
              style: theme.textTheme.titleMedium!.copyWith(
                color: theme.secondaryHeaderColor,
              ),
            ),
            SizedBox(height: 16.h),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border.all(color: theme.dividerColor),
                color: theme.primaryColorDark,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      border: Border.all(color: theme.dividerColor),
                      color: theme.primaryColor.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.calendar_month_outlined,
                      color: theme.primaryColor,
                      size: 26,
                    ),
                  ),
                  SizedBox(width: 16.w),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        date,
                        style: theme.textTheme.bodyMedium!.copyWith(
                          color: theme.shadowColor,
                        ),
                      ),
                      SizedBox(height: 3.h),
                      Text(event.time, style: theme.textTheme.bodyMedium),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 16.h),
            Text(
              localizations.eventDescriptionLabel,
              style: theme.textTheme.bodyMedium!.copyWith(
                color: theme.secondaryHeaderColor,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 8.h),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: theme.primaryColorDark,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                event.desc,
                style: theme.textTheme.bodyMedium!.copyWith(
                  color: theme.secondaryHeaderColor,
                  height: 1.5,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
