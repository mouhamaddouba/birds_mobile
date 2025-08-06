import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/features/@application/preventions/presentation/preventions/providers/preventions_controller_provider.dart';
import 'package:bird_matching_app/app/features/@application/preventions/presentation/preventions/widgets/views/preventions_filter_view.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../core/values/app_dimensions.dart';
import '../../../../../global_widgets/app_label_value_widget.dart';
import '../../../birds/birds_sheet/widgets/choose_birds_widget.dart';
import 'widgets/views/preventions_list_view.dart';

class PreventionsContent extends ConsumerWidget {
  const PreventionsContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return Column(
      children: [
        PreventionsFilterView(),

        //
        Expanded(
          child: const PreventionsListView(),
        ),
      ],
    );
  }
}
