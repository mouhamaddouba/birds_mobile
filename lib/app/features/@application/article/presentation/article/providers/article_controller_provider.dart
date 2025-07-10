import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../article_controller.dart';
import '../ui/article_ui_state.dart';

final articleControllerProvider = NotifierProvider.autoDispose<ArticleController, ArticleUiState>(
  () {
    return ArticleController();
  },
);
