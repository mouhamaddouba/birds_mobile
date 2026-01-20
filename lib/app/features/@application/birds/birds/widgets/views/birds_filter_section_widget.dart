import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/features/@application/birds/birds/providers/birds_controller_provider.dart';
import 'package:birds_mobile/app/features/@application/birds/birds/providers/birds_gender_translation_provider.dart';
import 'package:birds_mobile/app/features/@application/birds/birds/widgets/views/birds_field_search_view.dart';
import 'package:birds_mobile/app/features/@application/birds/core/enum/gender_enum.dart';
import 'package:birds_mobile/app/features/@application/dashboard/presentation/dashboard/models/color/color_model.dart';
import 'package:birds_mobile/app/features/@application/dashboard/presentation/dashboard/widgets/color_drop_down_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_button_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_container_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_drop_down_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

/// Enhanced filter section with collapsible UI
class BirdsFilterSectionWidget extends ConsumerStatefulWidget {
  const BirdsFilterSectionWidget({
    super.key,
  });

  @override
  ConsumerState<BirdsFilterSectionWidget> createState() => _BirdsFilterSectionWidgetState();
}

class _BirdsFilterSectionWidgetState extends ConsumerState<BirdsFilterSectionWidget> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _expandAnimation;
  bool _isExpanded = false;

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

    return AppContainerWidget(
      padding: EdgeInsets.zero,
      child: Column(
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

                  BirdsFieldSearchView(),

                  // Space
                  const Gap(
                    AppDimensions.marginOrPadding16,
                  ),

                  // Year Filter
                  AppLabelValueWidget(
                    label: context.localization.hatchYear,
                    valueWidget: AppDropDownWidget<int>(
                      items: _getYears(),
                      value: state.year,
                      builder: (
                        BuildContext context,
                        int index,
                      ) {
                        return AppTextWidget(
                          '${_getYears()[index]}',
                          withBackground: true,
                          backgroundVerticalPadding: AppDimensions.marginOrPadding10,
                        );
                      },
                      selectedItem: AppTextWidget(
                        state.year?.toString() ?? context.localization.allYears,
                        textColor: context.theme.textTheme.bodyLarge!.color,
                        withBackground: true,
                        suffix: AppIconWidget(
                          iconData: Icons.arrow_drop_down_rounded,
                          color: context.theme.textTheme.bodyLarge!.color,
                        ),
                      ),
                      onChanged: (
                        int? year,
                      ) {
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

                  // Space
                  const Gap(
                    AppDimensions.marginOrPadding16,
                  ),

                  // Sex Filter
                  AppLabelValueWidget(
                    label: context.localization.sex,
                    valueWidget: AppDropDownWidget<GenderEnum>(
                      items: GenderEnum.types,
                      value: state.sex.isEmpty ? null : GenderEnum.fromKey(state.sex),
                      builder: (
                        BuildContext context,
                        int index,
                      ) {
                        return AppTextWidget(
                          ref.watch(
                            birdsGenderTranslationProvider(
                              GenderEnum.values[index].key,
                            ),
                          ),
                          withBackground: true,
                          backgroundVerticalPadding: AppDimensions.marginOrPadding10,
                        );
                      },
                      selectedItem: AppTextWidget(
                        state.sex.isEmpty
                            ? context.localization.all
                            : ref.watch(
                                birdsGenderTranslationProvider(
                                  GenderEnum.fromKey(state.sex).key,
                                ),
                              ),
                        textColor: context.theme.textTheme.bodyLarge!.color,
                        withBackground: true,
                        suffix: AppIconWidget(
                          iconData: Icons.arrow_drop_down_rounded,
                          color: context.theme.textTheme.bodyLarge!.color,
                        ),
                      ),
                      onChanged: (
                        GenderEnum? gender,
                      ) {
                        final controller = ref.read(
                          birdsControllerProvider.notifier,
                        );
                        controller.updateFilter(
                          sex: gender?.key ?? '',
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

                  // Space
                  const Gap(
                    AppDimensions.marginOrPadding16,
                  ),

                  // Color Filter
                  AppLabelValueWidget(
                    label: context.localization.color,
                    valueWidget: ColorDropDownWidget(
                      color: null,
                      onChange: (
                        ColorModel? color,
                      ) {
                        final controller = ref.read(
                          birdsControllerProvider.notifier,
                        );
                        controller.updateFilter(
                          colorId: color?.id,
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

                  // Space
                  const Gap(
                    AppDimensions.marginOrPadding20,
                  ),

                  // Clear Filters Button
                  AppButtonWidget(
                    text: context.localization.clearFilters,
                    onPressed: () {
                      final controller = ref.read(
                        birdsControllerProvider.notifier,
                      );
                      controller.updateState(
                        newState: state.copyWith(
                          search: '',
                          sex: '',
                          year: null,
                          colorId: null,
                          page: 1,
                        ),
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
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<int> _getYears() {
    final currentYear = DateTime.now().year;
    return List.generate(
      10,
      (index) => currentYear - index,
    );
  }
}
