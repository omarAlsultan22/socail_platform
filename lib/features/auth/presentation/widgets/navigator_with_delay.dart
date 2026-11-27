import 'package:material_ui/material_ui.dart';
import 'package:social_app/core/constants/app_durations.dart';


class NavigatorWithDelay {
  static void build({
    required Widget link,
    required BuildContext context,
  }) {
    Future.delayed(AppDurations.veryShort, () {
      if(!context.mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => link
        ),
      );
    });
  }
}