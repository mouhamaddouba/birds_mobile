import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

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


    return const PreventionsListView();
  }
}
