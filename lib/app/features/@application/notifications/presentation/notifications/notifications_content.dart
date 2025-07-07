import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/global_widgets/app_progress_widget.dart';

import 'providers/notifications_controller_provider.dart';
import 'widgets/views/notifications_list_view.dart';

class NotificationsContent extends ConsumerWidget {
  const NotificationsContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoading = ref.watch(
      notificationsControllerProvider.select(
        (value) => value.isLoading,
      ),
    );

    if (isLoading) {
      return AppProgressWidget();
    }

    final viewModels = ref.watch(
      notificationsControllerProvider.select(
        (value) => value.viewModels,
      ),
    );

    return viewModels.isEmpty ? const SizedBox.shrink() : const NotificationsListView();
  }
}
