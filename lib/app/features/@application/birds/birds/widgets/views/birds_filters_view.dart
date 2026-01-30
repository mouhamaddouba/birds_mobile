import 'package:birds_mobile/app/core/extensions/colors_extensions.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/features/@application/birds/birds/providers/birds_controller_provider.dart';
import 'package:birds_mobile/app/features/@application/birds/birds/widgets/views/birds_field_search_view.dart';
import 'package:birds_mobile/app/global_widgets/app_button_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_container_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_year_widget.dart';
import 'package:birds_mobile/app/features/@application/birds/birds/widgets/views/birds_color_view.dart';
import 'package:birds_mobile/app/features/@application/birds/birds/widgets/views/birds_gender_view.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

/// Enhanced filter section with collapsible UI
class BirdsFiltersView extends ConsumerStatefulWidget {
  const BirdsFiltersView({
    super.key,
  });

  @override
  ConsumerState<BirdsFiltersView> createState() => _BirdsFilterSectionWidgetState();
}

class _BirdsFilterSectionWidgetState extends ConsumerState<BirdsFiltersView> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _expandAnimation;
  bool _isExpanded = false; // Initially collapsed (filters hidden)

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(
        milliseconds: 300,
      ),
    );
    _expandAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _toggleExpanded() {
    setState(
      () {
        _isExpanded = !_isExpanded;
        if (_isExpanded) {
          _animationController.forward();
        } else {
          _animationController.reverse();
        }
      },
    );
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    final state = ref.watch(
      birdsControllerProvider,
    );

    final isLoading = ref.watch(
      birdsControllerProvider.select(
        (value) => value.isLoading,
      ),
    );

    return AppContainerWidget(
      padding: EdgeInsets.zero,
      color: context.theme.scaffoldBackgroundColor,
      borderRadius: AppDimensions.radius12,
      shadowBottom: true,
      shadowEnd: true,
      shadowColor: context.theme.primaryColor.applyOpacity(
        value: 0.05,
      ),
      shadowBlurRadius: 6,
      shadowSpreadRadius: 0,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header - Always visible
          InkWell(
            onTap: _toggleExpanded,
            borderRadius: BorderRadius.circular(
              AppDimensions.radius08,
            ),
            child: Padding(
              padding: const EdgeInsets.all(
                AppDimensions.marginOrPadding16,
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.filter_list,
                    color: context.theme.primaryColor,
                    size: AppDimensions.iconSize24,
                  ),

                  // Space
                  const Gap(
                    AppDimensions.marginOrPadding12,
                  ),

                  Expanded(
                    child: AppTextWidget(
                      context.localization.searchAndFilter,
                      textColor: context.theme.colorScheme.onSurface,
                      fontSize: AppDimensions.fontSize16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  AnimatedRotation(
                    turns: _isExpanded ? 0.5 : 0,
                    duration: const Duration(
                      milliseconds: 300,
                    ),
                    child: Icon(
                      Icons.keyboard_arrow_down,
                      color: context.theme.colorScheme.onSurface.withValues(
                        alpha: 0.6,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Expandable filter content
          SizeTransition(
            sizeFactor: _expandAnimation,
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
                  // Divider
                  Divider(
                    color: context.theme.dividerColor,
                    height: 1,
                  ),

                  // Space
                  const Gap(
                    AppDimensions.marginOrPadding16,
                  ),

                  // Ring Number Search
                  AppTextWidget(
                    context.localization.ringNumber,
                    textColor: context.theme.colorScheme.onSurface.withValues(
                      alpha: 0.7,
                    ),
                    fontSize: AppDimensions.fontSize14,
                    fontWeight: FontWeight.w500,
                  ),

                  // Space
                  const Gap(
                    AppDimensions.marginOrPadding08,
                  ),

                  // Ring Number Search Field
                  BirdsFieldSearchView(),

                  // Space
                  const Gap(
                    AppDimensions.marginOrPadding16,
                  ),

                  // Hatch Year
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
                              final controller = ref.read(
                                birdsControllerProvider.notifier,
                              );
                              controller.updateFilter(
                                year: year,
                                onFailure: (
                                  message,
                                  dialogTypeEnum,
                                ) async {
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
                            icon: const Icon(
                              Icons.clear,
                              size: AppDimensions.iconSize20,
                            ),
                            onPressed: isLoading
                                ? null
                                : () {
                                    ref.read(birdsControllerProvider.notifier).clearYear();
                                  },
                          ),
                      ],
                    ),
                  ),

                  // Space
                  const Gap(
                    AppDimensions.marginOrPadding16,
                  ),

                  // Sex Filter
                  AppLabelValueWidget(
                    label: context.localization.sex,
                    valueWidget: Row(
                      children: [
                        const Expanded(
                          child: BirdsGenderView(
                            showLabel: false,
                          ),
                        ),
                        if (state.sex.isNotEmpty)
                          IconButton(
                            padding: EdgeInsets.zero,
                            icon: const Icon(
                              Icons.clear,
                              size: AppDimensions.iconSize20,
                            ),
                            onPressed: isLoading
                                ? null
                                : () {
                                    ref.read(birdsControllerProvider.notifier).clearSex();
                                  },
                          ),
                      ],
                    ),
                  ),

                  // Space
                  const Gap(
                    AppDimensions.marginOrPadding16,
                  ),

                  // Color Filter
                  AppLabelValueWidget(
                    label: context.localization.color,
                    valueWidget: Row(
                      children: [
                        const Expanded(
                          child: BirdsColorView(
                            showLabel: false,
                          ),
                        ),
                        // if (state.colorId != null)
                        //   IconButton(
                        //     padding: EdgeInsets.zero,
                        //     icon: const Icon(
                        //       Icons.clear,
                        //       size: AppDimensions.iconSize20,
                        //     ),
                        //     onPressed: () {
                        //       ref
                        //           .read(
                        //             birdsControllerProvider.notifier,
                        //           )
                        //           .clearColor();
                        //     },
                        //   ),
                      ],
                    ),
                  ),

                  // Space
                  const Gap(
                    AppDimensions.marginOrPadding20,
                  ),

                  // Apply Filters Button
                  AppButtonWidget(
                    disabled: isLoading,
                    text: context.localization.filter,
                    onPressed: () {
                      final controller = ref.read(
                        birdsControllerProvider.notifier,
                      );
                      controller.getAllBirds(
                        onFailure: (
                          message,
                          dialogTypeEnum,
                        ) async {
                          await context.showAlertDialog(
                            message: message,
                            dialogTypeEnum: dialogTypeEnum,
                          );
                        },
                      );
                    },
                  ),

                  // Space
                  const Gap(
                    AppDimensions.marginOrPadding12,
                  ),

                  // Clear Filters Button
                  AppButtonWidget(
                    disabled: isLoading,
                    text: context.localization.clearFilters,
                    isBordered: true,
                    textColor: context.theme.colorScheme.primary,
                    borderColor: context.theme.colorScheme.primary,
                    onPressed: () {
                      final controller = ref.read(
                        birdsControllerProvider.notifier,
                      );
                      controller.clearFilters(
                        onFailure: (
                          message,
                          dialogTypeEnum,
                        ) async {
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
