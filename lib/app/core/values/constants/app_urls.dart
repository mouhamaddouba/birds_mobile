import 'package:birds_mobile/app/core/env/env_configs.dart';

abstract class AppUrls {
  // static var serverUrl = EnvConfigs.serverUrl;
  static var serverUrl = 'https://fanciershub.com/public';
  static var serverStorageUrl = '$serverUrl/storage/';
  static var apiUrl = '$serverUrl/api/v1/';

  /// Settings
  static String get settingsGeneral => 'info/get';

  ///region Auth
  static String get login => 'auth/login';

  static String get register => 'auth/register';

  static String get forgotPassword => 'auth/forgotPassword';

  /// Region Birds

  static String birdsGet(
    int? id,
  ) =>
      'birds/get?'
      '${id != null ? 'id=$id' : ''}';

  static String birdsGetAll(
    int? page,
    String? search,
    String? sex,
    String? status,
    int? colorId,
    int? year,
    int? isFoster,
  ) {
    final queryParams = <String, dynamic>{};

    if (search != null && search.isNotEmpty) {
      queryParams['search'] = search;
    }
    if (sex != null && sex.isNotEmpty) {
      queryParams['sex'] = sex;
    }
    if (status != null && status.isNotEmpty) {
      queryParams['status'] = status;
    }
    if (colorId != null) {
      queryParams['color_id'] = colorId;
    }
    if (year != null) {
      queryParams['year'] = year;
    }
    if (isFoster != null) {
      queryParams['foster'] = isFoster;
    }
    if (page != null) {
      queryParams['page'] = page;
    }

    final queryString = queryParams.entries
        .map(
          (e) => '${e.key}=${Uri.encodeComponent(
            e.value.toString(),
          )}',
        )
        .join('&');

    return 'birds/getAll${queryString.isNotEmpty ? '?$queryString' : ''}';
  }

  static String get postBird => 'birds/upsert';

  static String editBird(
    int? isFoster,
  ) =>
      'birds/upsert?'
      '${isFoster != null ? 'is_foster=$isFoster' : ''}';

  static String deleteBird(
    int? id,
  ) =>
      'birds/delete?'
      '${id != null ? 'id=$id' : ''}';

  ///region Birds

  /// region Categories
  static String categoriesGetAll() => 'info/categories/getAll';

  /// endregion Categories

  /// region Articles
  static String articlesGetAll({
    int? perPage,
    int? categoryId,
  }) =>
      'info/articles/getAll?'
      // '${perPage != null ? 'per_page=$perPage' : ''}'
      '${categoryId != null ? '&categoryId=$categoryId' : ''}';

  static String articlesGet({
    int? idOrSlug,
  }) =>
      'info/articles/get?'
      '${idOrSlug != null ? 'id_or_slug=$idOrSlug' : ''}';

  /// endregion Articles

  /// Get Health Dashboard
  
  static String healthDashboardGetAll({
    int? birdId,
  }) =>
      'health/getAll?'
      '${birdId != null ? 'bird_id=$birdId' : ''}';

  static String healthPredefinedItems() => 'health/predefined-items';

  ///region Vaccines

  static String get vaccineUpsert => 'health/vaccines/upsert';

  static String vaccineGet(
    int? id,
  ) =>
      'health/vaccines/get?'
      '${id != null ? 'id=$id' : ''}';

  static String deleteVaccine(
    int? id,
  ) =>
      'health/vaccines/delete?'
      '${id != null ? 'id=$id' : ''}';

  static String vaccineGetAll(
    int? perPage,
    int? id,
    int? birdId,
  ) =>
      'health/vaccines/getAll?'
      '${perPage != null ? 'per_page=$perPage' : ''}'
      '${id != null ? '&id=$id' : ''}'
      '${birdId != null ? '&bird_id=$birdId' : ''}';

  ///endregion Vaccines

  ///region Disease

  static String get diseaseUpsert => 'health/diseases/upsert';

  static String diseaseGet(
    int? id,
  ) =>
      'health/diseases/get?'
      '${id != null ? 'id=$id' : ''}';

  static String deleteDisease(
    int? id,
  ) =>
      'health/diseases/delete?'
      '${id != null ? 'id=$id' : ''}';

  static String diseaseGetAll(
    int? perPage,
    int? birdId,
  ) =>
      'health/diseases/getAll?'
      '${perPage != null ? 'per_page=$perPage' : ''}'
      '${birdId != null ? '&bird_id=$birdId' : ''}';

  ///endregion Disease

  ///region Prevention

  static String get preventionUpsert => 'health/preventions/upsert';

  static String preventionGet(
    int? id,
  ) =>
      'health/preventions/get?'
      '${id != null ? 'id=$id' : ''}';

  static String deletePrevention(
    int? id,
  ) =>
      'health/preventions/delete?'
      '${id != null ? 'id=$id' : ''}';

  static String preventionsGetAll(
    int? perPage,
    int? id,
    int? birdId,
  ) =>
      'health/preventions/getAll?'
      '${perPage != null ? 'per_page=$perPage' : ''}'
      '${id != null ? '&id=$id' : ''}'
      '${birdId != null ? '&bird_id=$birdId' : ''}';

  ///endregion Prevention

  static String get colors => 'birds/colors/getAll';

  static String get markings => 'birds/markings/getAll';

  static String get patterns => 'birds/patterns/getAll';

  static String get colorModifiers => 'birds/color-modifiers/getAll';

  static String get parents => 'birds/parents/getAll';

  ///endregion Auth

  static String get accountUpdate => 'account/update';

  static String get sendMessage => 'sendMessage';

  static String get logout => 'logout';

  static String get changePassword => 'changePassword';
}

extension StringsExtension on String {
  String get toUrl => '${AppUrls.serverStorageUrl}$this';
}
