import 'package:evently_project/core/constant/app_category.dart';
import 'package:evently_project/modules/event/model/event_model.dart';
import 'package:evently_project/modules/layout/services/layout_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

class EventWidget extends StatelessWidget {
  final ThemeData theme;
  final EventModel event;
  void Function(void Function()) update;
  EventWidget({
    super.key,
    required this.theme,
    required this.event,
    required this.update,
  });
  @override
  Widget build(BuildContext context) {
    bool isFav = event.userFav.contains(FirebaseAuth.instance.currentUser!.uid);
    var category = categories.firstWhere(
      (element) => element.id == event.categoryId,
    );

    return Container(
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

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            margin: EdgeInsetsDirectional.only(start: 8, top: 8),
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16.r),
              color: theme.scaffoldBackgroundColor,
            ),
            child: Text(
              DateFormat(
                "dd / MMM",
                Localizations.localeOf(context).toString(),
              ).format(DateTime.parse(event.date)),
              style: theme.textTheme.titleMedium,
            ),
          ),
          Container(
            margin: EdgeInsetsDirectional.only(start: 8, bottom: 8),
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16.r),
              color: theme.scaffoldBackgroundColor,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    event.title,
                    style: theme.textTheme.titleLarge!.copyWith(
                      fontSize: 16.sp,
                    ),
                  ),
                ),
                Text(event.userFav.length.toString()),
                SizedBox(width: 4.w),
                InkWell(
                  onTap: () async {
                    await LayoutService().toggleFav(event);
                    update(() {});
                  },
                  child: Icon(
                    isFav ? Icons.favorite : Icons.favorite_outline_rounded,
                    color: theme.primaryColor,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
