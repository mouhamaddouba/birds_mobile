import 'package:birds_mobile/app/features/@application/vaccines/presentaion/vaccines/providers/vaccines_controller_provider.dart';
import 'package:birds_mobile/app/features/@application/vaccines/presentaion/vaccines/widgets/views/vaccines_filter_view.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'widgets/views/vaccines_grouped_list_view.dart';

class VaccinesContent extends ConsumerWidget {
  const VaccinesContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return Column(
      children: [
        VaccinesFilterView(),

        //
        Expanded(
          child: const VaccinesGroupedListView(),
        ),
      ],
    );
  }
}
