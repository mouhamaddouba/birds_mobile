import 'package:bird_matching_app/app/core/env/enums/flavor_enum.dart';
import 'package:bird_matching_app/app/core/env/env_configs.dart';

abstract class AppFonts {
  static const tajawal = 'Tajawal';

  static String get family {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return tajawal;
    }

    return tajawal;
  }
}
