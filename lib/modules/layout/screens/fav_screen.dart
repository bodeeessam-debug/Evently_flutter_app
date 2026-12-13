import 'package:evently_project/l10n/app_localizations.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../services/layout_service.dart';
import '../widgets/event_widget.dart';

class FavScreen extends StatelessWidget {
  const FavScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    var theme = Theme.of(context);
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            StatefulBuilder(
              builder: (context, update) {
                return FutureBuilder(
                  future: LayoutService().getFavEvents(),
                  builder: (context, snapshot) {
                    if (snapshot.hasData) {
                      var events = snapshot.data??[];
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
                              return EventWidget(
                                update: update,
                                theme: theme,
                                event: events[index],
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
                      return Center(child: Text(localizations.favoritesLoadFailed));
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
