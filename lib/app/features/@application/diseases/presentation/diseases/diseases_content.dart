import 'package:bird_matching_app/app/features/@application/diseases/presentation/diseases/widgets/views/diseases_filter_view.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'widgets/views/diseases_list_view.dart';

class DiseasesContent extends ConsumerWidget {
  const DiseasesContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return Column(
      children: [
        DiseasesFilterView(),

        //
        const DiseasesListView(),
      ],
    );
  }
}
