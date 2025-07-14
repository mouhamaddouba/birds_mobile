import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'widgets/views/bird_upsert_fields_view.dart';

class BirdUpsertContent extends ConsumerWidget {
  const BirdUpsertContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return BirdUpsertFieldsView();
  }
}
