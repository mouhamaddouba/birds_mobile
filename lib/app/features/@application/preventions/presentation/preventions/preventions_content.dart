import 'package:birds_mobile/app/features/@application/preventions/presentation/preventions/providers/preventions_controller_provider.dart';
import 'package:birds_mobile/app/features/@application/preventions/presentation/preventions/widgets/views/preventions_filter_view.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'widgets/views/preventions_grouped_list_view.dart';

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
          child: const PreventionsGroupedListView(),
        ),
      ],
    );
  }
}
