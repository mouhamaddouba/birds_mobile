import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/features/@application/birds/birds_sheet/widgets/choose_birds_widget.dart';
import 'package:bird_matching_app/app/features/@application/vaccines/presentaion/vaccines/providers/vaccines_controller_provider.dart';
import 'package:bird_matching_app/app/features/@application/vaccines/presentaion/vaccines/widgets/views/vaccines_filter_view.dart';
import 'package:bird_matching_app/app/global_widgets/app_label_value_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'widgets/views/vaccines_list_view.dart';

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
          child: const VaccinesListView(),
        ),
      ],
    );
  }
}
