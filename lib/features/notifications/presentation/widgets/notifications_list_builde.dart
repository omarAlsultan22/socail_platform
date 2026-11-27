import 'package:material_ui/material_ui.dart';
import 'package:social_app/core/constants/app_paddings.dart';
import 'package:social_app/core/constants/app_text_styles.dart';
import 'package:social_app/features/notifications/data/models/notification_model.dart';
import 'package:social_app/features/notifications/presentation/widgets/layouts/notifications_layout.dart';


class NotificationListBuilder extends StatelessWidget {
  final List<NotificationsModel> notificationData;

  const NotificationListBuilder({super.key, required this.notificationData});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: AppPaddings.xs,
          child: Text(
            'Notifications',
            style: AppTextStyles.boldXLarge,
          ),
        ),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) =>
              NotificationsLayout(
                  notificationsModel: notificationData[index]
              ),
          itemCount: notificationData.length,
          key: const Key('notification_list'), // Add a key
        ),
      ],
    );
  }
}