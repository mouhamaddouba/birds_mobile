import 'package:birds_mobile/app/core/extensions/colors_extensions.dart';
import 'package:birds_mobile/app/features/@application/health_dashboard/presentation/health_dashboard/providers/health_dashboard_controller_provider.dart';
import 'package:birds_mobile/app/features/@application/health_dashboard/presentation/health_dashboard/routing/health_dashboard_routing.dart';
import 'package:birds_mobile/app/core/motion/app_entrance.dart';
import 'package:birds_mobile/app/core/values/app_fonts.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/global_widgets/app_container_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';

class HealthDashboardListView extends ConsumerWidget {
  const HealthDashboardListView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final upcomingVaccines = ref.watch(
      healthDashboardControllerProvider.select(
        (s) => s.upcomingVaccines,
      ),
    );
    final upcomingPreventions = ref.watch(
      healthDashboardControllerProvider.select(
        (s) => s.upcomingPreventions,
      ),
    );
    final activeDiseases = ref.watch(
      healthDashboardControllerProvider.select(
        (s) => s.activeDiseases,
      ),
    );
    final locale = Localizations.localeOf(context).languageCode;

    String nameOf(Map<String, String> name) => name[locale] ?? name.values.firstOrNull ?? '';

    // These lists used to always show their empty state, even when the
    // dashboard returned upcoming records. They now show the data.
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppDimensions.marginOrPadding16,
      ),
      child: Column(
        children: [
          // Upcoming vaccines section
          _Section(
            title: context.localization.upcomingVaccines,
            viewAllOnPressed: () {
              context.healthDashboardToVaccines();
            },
            child: upcomingVaccines.isEmpty
                ? _EmptyStateCard(
                    message: context.localization.noUpcomingVaccines,
                  )
                : _Timeline(
                    items: [
                      for (final v in upcomingVaccines.take(4))
                        _TimelineItem(
                          date: v.nextDueDate,
                          title: nameOf(v.vaccineType.name),
                          subtitle: v.bird.ringNumber,
                          icon: Icons.vaccines_rounded,
                          color: const Color(0xFF3D7BB8),
                        ),
                    ],
                  ),
          ),

          Gap(
            AppDimensions.marginOrPadding20,
          ),

          // Upcoming preventions section
          _Section(
            title: context.localization.upcomingPreventiveCare,
            viewAllOnPressed: () {
              context.healthDashboardToPreventions();
            },
            child: upcomingPreventions.isEmpty
                ? _EmptyStateCard(
                    message: context.localization.noUpcomingPreventions,
                  )
                : _Timeline(
                    items: [
                      for (final p in upcomingPreventions.take(4))
                        _TimelineItem(
                          date: p.nextDueDate,
                          title: nameOf(p.preventionType.name),
                          subtitle: p.bird.ringNumber,
                          icon: Icons.shield_rounded,
                          color: const Color(0xFF1F9C8C),
                        ),
                    ],
                  ),
          ),

          Gap(
            AppDimensions.marginOrPadding20,
          ),

          // Active Diseases section
          _Section(
            title: context.localization.activeDiseases,
            viewAllOnPressed: () {
              context.healthDashboardToDiseases();
            },
            child: activeDiseases.isEmpty
                ? _EmptyStateCard(
                    message: context.localization.noActiveDiseases,
                  )
                : _Timeline(
                    items: [
                      for (final d in activeDiseases.take(4))
                        _TimelineItem(
                          date: d.nextCheckupAt,
                          title: nameOf(d.diseaseType.name),
                          subtitle: d.bird.ringNumber,
                          icon: Icons.coronavirus_rounded,
                          color: const Color(0xFFD9643A),
                        ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}

class _TimelineItem {
  final DateTime date;
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;

  const _TimelineItem({
    required this.date,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
  });
}

/// Upcoming records as a small timeline: a date stone, a thread line, and
/// how many days are left.
class _Timeline extends StatelessWidget {
  final List<_TimelineItem> items;

  const _Timeline({
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = context.theme.colorScheme;
    final locale = Localizations.localeOf(context).languageCode;
    final today = DateUtils.dateOnly(DateTime.now());

    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: scheme.onSurface.withValues(alpha: 0.05),
        ),
      ),
      child: Column(
        children: [
          for (var i = 0; i < items.length; i++)
            AppEntrance(
              index: i,
              tilt: false,
              child: Builder(
                builder: (context) {
                  final item = items[i];
                  final days = DateUtils.dateOnly(item.date).difference(today).inDays;
                  final isLast = i == items.length - 1;
                  return IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const SizedBox(
                          width: 14,
                        ),
                        // Date stone + thread
                        SizedBox(
                          width: 50,
                          child: Column(
                            children: [
                              const SizedBox(
                                height: 10,
                              ),
                              Container(
                                width: 50,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: item.color.withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: Column(
                                  children: [
                                    AppTextWidget(
                                      '${item.date.day}',
                                      textColor: item.color,
                                      fontSize: AppDimensions.fontSize18,
                                      fontWeight: FontWeight.w800,
                                    ),
                                    AppTextWidget(
                                      DateFormat.MMM(locale).format(item.date),
                                      textColor: item.color.withValues(alpha: 0.8),
                                      fontSize: AppDimensions.fontSize10,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ],
                                ),
                              ),
                              if (!isLast)
                                Expanded(
                                  child: Container(
                                    width: 2,
                                    margin: const EdgeInsets.only(
                                      top: 4,
                                    ),
                                    color: scheme.onSurface.withValues(alpha: 0.06),
                                  ),
                                )
                              else
                                const SizedBox(
                                  height: 10,
                                ),
                            ],
                          ),
                        ),
                        const SizedBox(
                          width: 12,
                        ),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              vertical: 14,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                AppTextWidget(
                                  item.title,
                                  textColor: scheme.onSurface,
                                  fontSize: AppDimensions.fontSize14,
                                  fontWeight: FontWeight.w700,
                                  maxLines: 1,
                                ),
                                const SizedBox(
                                  height: 2,
                                ),
                                Row(
                                  children: [
                                    Icon(
                                      item.icon,
                                      size: 13,
                                      color: scheme.onSurface.withValues(alpha: 0.4),
                                    ),
                                    const SizedBox(
                                      width: 4,
                                    ),
                                    Flexible(
                                      child: Text(
                                        item.subtitle,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        textDirection: TextDirection.ltr,
                                        style: TextStyle(
                                          fontFamily: AppFonts.family,
                                          fontSize: AppDimensions.fontSize12,
                                          color: scheme.onSurface.withValues(alpha: 0.55),
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsetsDirectional.only(
                            end: 14,
                          ),
                          child: Center(
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: (days <= 3 ? const Color(0xFFD9643A) : scheme.primary).withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Directionality(
                                textDirection: TextDirection.ltr,
                                child: AppTextWidget(
                                  days <= 0 ? '0' : '+$days',
                                  textColor: days <= 3 ? const Color(0xFFD9643A) : scheme.primary,
                                  fontSize: AppDimensions.fontSize12,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  final String title;
  final VoidCallback viewAllOnPressed;
  final Widget child;

  const _Section({
    required this.title,
    required this.viewAllOnPressed,
    required this.child,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Column(
      children: [
        // Section Header
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Title
            AppTextWidget(
              title,
              fontSize: AppDimensions.fontSize16,
              fontWeight: FontWeight.bold,
              textColor: context.theme.colorScheme.onSurface,
            ),

            // View All Button
            AppContainerWidget(
              onTap: viewAllOnPressed,
              padding: EdgeInsets.symmetric(
                horizontal: AppDimensions.marginOrPadding12,
                vertical: AppDimensions.marginOrPadding06,
              ),
              color: Colors.transparent,
              borderRadius: AppDimensions.radius08,
              border: Border.all(
                color: const Color(
                  0xFF5D9CEC,
                ),
              ),
              child: AppTextWidget(
                context.localization.viewAll,
                fontSize: AppDimensions.fontSize12,
                textColor: const Color(
                  0xFF5D9CEC,
                ),
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),

        Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Section Content
        child,
      ],
    );
  }
}

class _EmptyStateCard extends StatelessWidget {
  final String message;

  const _EmptyStateCard({
    required this.message,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return AppContainerWidget(
      width: double.infinity,
      color: Colors.white,
      borderRadius: AppDimensions.radius12,
      padding: EdgeInsets.all(
        AppDimensions.marginOrPadding24,
      ),
      border: Border.all(
        color: context.theme.dividerColor.applyOpacity(
          value: 0.5,
        ),
      ),
      child: Center(
        child: AppTextWidget(
          message,
          textColor: Colors.grey,
          fontSize: AppDimensions.fontSize14,
        ),
      ),
    );
  }
}
