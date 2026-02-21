import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/values/app_colors.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';
import 'package:birds_mobile/app/features/@application/dosage_tasks/domain/models/dosage_task.dart';

import '../../../../../../../l10n/providers/app_localization_provider.dart';

class DosageTaskRecordSectionWidget extends ConsumerWidget {
  final DosageTask task;

  const DosageTaskRecordSectionWidget({
    super.key,
    required this.task,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final loc = context.localization;
    final appLocalization = ref.read(appLocalizationProvider);
    final locale = appLocalization.getLocaleKey().split('_').first;

    final sectionTitle = task.diseaseRecord != null
        ? loc.diseaseRecord
        : task.vaccinationRecord != null
            ? loc.vaccinationRecord
            : task.preventionRecord != null
                ? loc.preventionRecord
                : loc.notes;

    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: AppDimensions.marginOrPadding16,
        vertical: AppDimensions.marginOrPadding08,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radius12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.marginOrPadding16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppTextWidget(
              sectionTitle,
              fontSize: AppDimensions.fontSize16,
              fontWeight: FontWeight.w600,
            ),
            const Gap(AppDimensions.marginOrPadding12),
            _buildRecordDetails(context, locale),
          ],
        ),
      ),
    );
  }

  Widget _buildRecordDetails(BuildContext context, String locale) {
    if (task.diseaseRecord != null) return _buildDiseaseDetails(context, locale);
    if (task.vaccinationRecord != null) return _buildVaccinationDetails(context, locale);
    if (task.preventionRecord != null) return _buildPreventionDetails(context, locale);
    return AppTextWidget(context.localization.noRecordAvailable);
  }

  Widget _buildDiseaseDetails(BuildContext context, String locale) {
    final loc = context.localization;
    final record = task.diseaseRecord!;
    final typeName = record.diseaseType?.name[locale] ?? '';

    return _RecordContainer(
      children: [
        _InfoRow(label: loc.diseaseType, value: typeName),
        if (record.diagnosedAt != null)
          _InfoRow(
            label: loc.diagnosedAt,
            value: DateFormat('yyyy-MM-dd').format(record.diagnosedAt!),
          ),
        if (record.dosage != null) _InfoRow(label: loc.dosage, value: record.dosage!),
        if (record.treatment != null) _InfoRow(label: loc.treatment, value: record.treatment!),
        if (record.frequency != null) _InfoRow(label: loc.frequency, value: record.frequency!),
      ],
    );
  }

  Widget _buildVaccinationDetails(BuildContext context, String locale) {
    final loc = context.localization;
    final record = task.vaccinationRecord!;
    final typeName = record.vaccineType?.name[locale] ?? '';

    return _RecordContainer(
      children: [
        _InfoRow(label: loc.vaccineType, value: typeName),
        if (record.administeredAt != null)
          _InfoRow(
            label: loc.administeredAt,
            value: DateFormat('yyyy-MM-dd').format(record.administeredAt!),
          ),
        if (record.frequency != null) _InfoRow(label: loc.frequency, value: record.frequency!),
      ],
    );
  }

  Widget _buildPreventionDetails(BuildContext context, String locale) {
    final loc = context.localization;
    final record = task.preventionRecord!;
    final typeName = record.preventionType?.name[locale] ?? '';

    return _RecordContainer(
      children: [
        _InfoRow(label: loc.preventionType, value: typeName),
        if (record.administeredAt != null)
          _InfoRow(
            label: loc.administeredAt,
            value: DateFormat('yyyy-MM-dd').format(record.administeredAt!),
          ),
        if (record.dosage.isNotEmpty) _InfoRow(label: loc.dosage, value: record.dosage),
        if (record.frequency != null) _InfoRow(label: loc.frequency, value: record.frequency!),
      ],
    );
  }
}

class _RecordContainer extends StatelessWidget {
  final List<Widget> children;
  const _RecordContainer({required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppDimensions.marginOrPadding12),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(AppDimensions.radius08),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: children,
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: AppDimensions.marginOrPadding04,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppTextWidget(
            '$label: ',
            fontSize: AppDimensions.fontSize12,
            textColor: AppColors.black05,
          ),
          Expanded(
            child: AppTextWidget(
              value,
              fontSize: AppDimensions.fontSize12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
