import 'package:flutter/material.dart' as material;
import 'package:jiffy/jiffy.dart';

import '../log/app_log_utils.dart';
import '../values/constants/enums/date_time_type_enum.dart';

extension StringExtension on String {
  String get hardcoded => this;

  bool get isArabic {
    for (var char in runes) {
      if (char >= 0x0600 && char <= 0x06FF) {
        return true;
      }
    }

    return false;
  }

  material.TextDirection get textDirection => isArabic ? material.TextDirection.rtl : material.TextDirection.ltr;

  String toDate({
    DateTimeTypeEnum formatType = DateTimeTypeEnum.dateTimeFormat06,
    bool isUtc = true,
  }) {
    try {
      if (isEmpty) {
        return this;
      }

      final dateTime = Jiffy.parse(
        this,
        isUtc: isUtc,
      );

      return dateTime.toLocal().format(
            pattern: formatType.format,
          );
    } catch (ex) {
      AppLogUtils.errorLog(
        message: 'toDate extension',
        exception: ex,
      );
    }

    return this;
  }
}

extension StringNullableExtension on String? {
  DateTime? get parseToDateTime {
    try {
      if (this != null) {
        final dataTime = Jiffy.parse(
          this!,
          isUtc: true,
        ).dateTime;

        return dataTime;
      }
    } catch (exception, stackTrace) {
      AppLogUtils.errorLog(
        exception: exception,
        stackTrace: stackTrace,
      );
    }

    return null;
  }
}
