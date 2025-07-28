import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../article_details_controller.dart';
import '../ui/article_details_ui_state.dart';

final articleDetailsControllerProvider = NotifierProvider.autoDispose<ArticleDetailsController, ArticleDetailsUiState>(
  () {
    return ArticleDetailsController();
  },
);
