import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../articles_controller.dart';
import '../ui/articles_ui_state.dart';

final articlesControllerProvider = NotifierProvider.autoDispose<ArticlesController, ArticlesUiState>(
  () {
    return ArticlesController();
  },
);
