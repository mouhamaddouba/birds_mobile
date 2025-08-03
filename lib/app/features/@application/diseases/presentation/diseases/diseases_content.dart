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
    return const DiseasesListView();
  }
}
