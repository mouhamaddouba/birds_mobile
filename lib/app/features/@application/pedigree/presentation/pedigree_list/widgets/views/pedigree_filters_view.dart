import 'package:birds_mobile/app/core/extensions/colors_extensions.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/global_widgets/app_button_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_container_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_year_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'package:birds_mobile/app/features/@application/pedigree/presentation/pedigree_list/providers/pedigree_list_controller_provider.dart';
import 'package:birds_mobile/app/features/@application/pedigree/presentation/pedigree_list/hooks/pedigree_search_hook.dart';
import 'package:birds_mobile/app/features/@application/pedigree/presentation/pedigree_list/widgets/views/pedigree_gender_view.dart';
import 'package:birds_mobile/app/features/@application/pedigree/presentation/pedigree_list/widgets/views/pedigree_color_view.dart';

class PedigreeFiltersView extends HookConsumerWidget {
  const PedigreeFiltersView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(pedigreeListControllerProvider);
    final isLoading = state.isLoading;

    final isExpanded = useState(false);
    final animationController = useAnimationController(
      duration: const Duration(milliseconds: 300),
    );

    useEffect(() {
      if (isExpanded.value) {
        animationController.forward();
      } else {
        animationController.reverse();
      }
      return null;
    }, [isExpanded.value]);

    final searchTextEditingController = usePedigreeSearch(
      ref: ref,
      initialText: state.search,
    );

    return AppContainerWidget(
      padding: EdgeInsets.zero,
      color: context.theme.scaffoldBackgroundColor,
      borderRadius: AppDimensions.radius12,
      shadowBottom: true,
      shadowEnd: true,
      shadowColor: context.theme.primaryColor.applyOpacity(value: 0.05),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header - Always visible
          InkWell(
            onTap: () => isExpanded.value = !isExpanded.value,
            borderRadius: BorderRadius.circular(AppDimensions.radius08),
            child: Padding(
              padding: const EdgeInsets.all(AppDimensions.marginOrPadding16),
              child: Row(
                children: [
                  Icon(
                    Icons.filter_list,
                    color: context.theme.primaryColor,
                    size: AppDimensions.iconSize24,
                  ),
                  const Gap(AppDimensions.marginOrPadding12),
                  Expanded(
                    child: AppTextWidget(
                      context.localization.searchAndFilter,
                      textColor: context.theme.colorScheme.onSurface,
                      fontSize: AppDimensions.fontSize16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  AnimatedRotation(
                    turns: isExpanded.value ? 0.5 : 0,
                    duration: const Duration(milliseconds: 300),
                    child: Icon(
                      Icons.keyboard_arrow_down,
                      color: context.theme.colorScheme.onSurface.withValues(alpha: 0.6),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Expandable filter content
          SizeTransition(
            sizeFactor: CurvedAnimation(
              parent: animationController,
              curve: Curves.easeInOut,
            ),
            child: Padding(
              padding: const EdgeInsets.only(
                left: AppDimensions.marginOrPadding16,
                right: AppDimensions.marginOrPadding16,
                bottom: AppDimensions.marginOrPadding16,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Divider(color: context.theme.dividerColor, height: 1),
                  const Gap(AppDimensions.marginOrPadding16),

                  // Ring Number Search
                  AppTextWidget(
                    context.localization.ringNumber,
                    textColor: context.theme.colorScheme.onSurface.withValues(alpha: 0.7),
                    fontSize: AppDimensions.fontSize14,
                    fontWeight: FontWeight.w500,
                  ),
                  const Gap(AppDimensions.marginOrPadding08),
                  AppTextFieldWidget(
                    isEnabled: !isLoading,
                    height: AppDimensions.height40,
                    hintText: context.localization.search,
                    textController: searchTextEditingController,
                    maxLines: 1,
                    textInputAction: TextInputAction.search,
                    onFieldSubmitted: (String text) {
                      ref.read(pedigreeListControllerProvider.notifier).updateFilter(
                            search: text,
                            onFailure: (message, dialogTypeEnum) async {
                              await context.showAlertDialog(
                                message: message,
                                dialogTypeEnum: dialogTypeEnum,
                              );
                            },
                          );
                    },
                    prefixIconData: Icons.search,
                    suffixIconData: state.search.isEmpty ? null : Icons.clear,
                    onSuffixIconTap: () {
                      searchTextEditingController.clear();
                      ref.read(pedigreeListControllerProvider.notifier).updateFilter(
                            search: '',
                            onFailure: (message, dialogTypeEnum) async {
                              await context.showAlertDialog(
                                message: message,
                                dialogTypeEnum: dialogTypeEnum,
                              );
                            },
                          );
                    },
                  ),
                  const Gap(AppDimensions.marginOrPadding16),

                  // Year
                  AppLabelValueWidget(
                    label: context.localization.hatchYear,
                    valueWidget: Row(
                      children: [
                        Expanded(
                          child: AppYearWidget(
                            isEnabled: !isLoading,
                            value: state.year,
                            yearsCount: 10,
                            onChanged: (int? year) {
                              ref.read(pedigreeListControllerProvider.notifier).updateFilter(
                                    year: year,
                                    onFailure: (message, dialogTypeEnum) async {
                                      await context.showAlertDialog(
                                        message: message,
                                        dialogTypeEnum: dialogTypeEnum,
                                      );
                                    },
                                  );
                            },
                          ),
                        ),
                        if (state.year != null)
                          IconButton(
                            padding: EdgeInsets.zero,
                            icon: const Icon(Icons.clear, size: AppDimensions.iconSize20),
                            onPressed: isLoading
                                ? null
                                : () {
                                    ref.read(pedigreeListControllerProvider.notifier).updateFilter(
                                          clearYear: true,
                                          onFailure: (message, dialogTypeEnum) async {},
                                        );
                                  },
                          ),
                      ],
                    ),
                  ),
                  const Gap(AppDimensions.marginOrPadding16),

                  // Sex
                  AppLabelValueWidget(
                    label: context.localization.sex,
                    valueWidget: Row(
                      children: [
                        const Expanded(
                          child: PedigreeGenderView(showLabel: false),
                        ),
                        if (state.sex.isNotEmpty)
                          IconButton(
                            padding: EdgeInsets.zero,
                            icon: const Icon(Icons.clear, size: AppDimensions.iconSize20),
                            onPressed: isLoading
                                ? null
                                : () {
                                    ref.read(pedigreeListControllerProvider.notifier).updateFilter(
                                          sex: '',
                                          onFailure: (message, dialogTypeEnum) async {},
                                        );
                                  },
                          ),
                      ],
                    ),
                  ),
                  const Gap(AppDimensions.marginOrPadding16),

                  // Color
                  AppLabelValueWidget(
                    label: context.localization.color,
                    valueWidget: const PedigreeColorView(showLabel: false),
                  ),
                  const Gap(AppDimensions.marginOrPadding20),

                  // Actions
                  AppButtonWidget(
                    disabled: isLoading,
                    text: context.localization.filter,
                    onPressed: () {
                      ref.read(pedigreeListControllerProvider.notifier).getAllBirds(
                        onFailure: (message, dialogTypeEnum) async {
                          await context.showAlertDialog(
                            message: message,
                            dialogTypeEnum: dialogTypeEnum,
                          );
                        },
                      );
                    },
                  ),
                  const Gap(AppDimensions.marginOrPadding12),
                  AppButtonWidget(
                    disabled: isLoading,
                    text: context.localization.clearFilters,
                    isBordered: true,
                    textColor: context.theme.colorScheme.primary,
                    borderColor: context.theme.colorScheme.primary,
                    onPressed: () {
                      searchTextEditingController.clear();
                      ref.read(pedigreeListControllerProvider.notifier).clearFilters(
                        onFailure: (message, dialogTypeEnum) async {
                          await context.showAlertDialog(
                            message: message,
                            dialogTypeEnum: dialogTypeEnum,
                          );
                        },
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
