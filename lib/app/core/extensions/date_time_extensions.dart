import 'package:jiffy/jiffy.dart';

extension JiffyExtensions on Jiffy {
  static Jiffy parseOrNow(
    String? dateString, [
    bool isUtc = true,
  ]) {
    if (dateString == null || dateString.isEmpty) {
      return Jiffy.now();
    }

    try {
      return Jiffy.parse(
        dateString,
        isUtc: isUtc,
      );
    } catch (error, stackTrace) {
      return Jiffy.now();
    }
  }

  static Jiffy? parseOrNowNullable(
    String? dateString, [
    bool isUtc = true,
  ]) {
    if (dateString == null || dateString.isEmpty) {
      return null;
    }

    try {
      return Jiffy.parse(
        dateString,
        isUtc: isUtc,
      );
    } catch (error, stackTrace) {
      return null;
    }
  }
}
