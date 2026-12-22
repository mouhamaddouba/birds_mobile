abstract class AppUrls {
  // static var serverUrl = EnvConfigs.serverUrl;
  static var serverUrl = 'https://fanciershub.com/public';
  static var serverStorageUrl = '$serverUrl/storage/';
  static var apiUrl = '$serverUrl/api/v1/';

  /// The real server is currently unreachable, so the app answers every
  /// request from the in-app mock backend by default.
  /// Run with `--dart-define=USE_MOCK_API=false` to use the real server.
  static const useMockApi = bool.fromEnvironment(
    'USE_MOCK_API',
    defaultValue: true,
  );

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

  static String pedigreeGetAll(
    int? page,
    String? search,
    String? sex,
    String? status,
    int? colorId,
    int? year,
    int? perPage,
  ) {
    final queryParams = <String, dynamic>{
      'ring_number': search ?? '',
      'year': year ?? '',
      'sex': sex ?? '',
      'color_id': colorId ?? '',
      'per_page': perPage ?? 12,
    };

    if (status != null && status.isNotEmpty) {
      queryParams['status'] = status;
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

    return 'pedigree/getAll${queryString.isNotEmpty ? '?$queryString' : ''}';
  }

  static String pedigreeGetTree(
    int? id,
    int generations,
  ) =>
      'pedigree/$id/data?generations=$generations';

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

  ///region Foster Schedule
  static String fosterScheduleGetAll(
    int? year,
  ) =>
      'foster-schedule/getAll${year != null ? '?year=$year' : ''}';

  static String fosterScheduleAvailableBirds(
    int? year,
  ) =>
      'foster-schedule/availableBirds${year != null ? '?year=$year' : ''}';

  static String fosterScheduleReleaseEgg(
    int? id,
  ) =>
      'foster-schedule/$id/releaseEgg';

  /// region Breeding
  static String breedingCreate(
    int? breedingSeason,
  ) =>
      'breeding/create${breedingSeason != null ? '?breeding_season=$breedingSeason' : ''}';

  static String get breedingSetBoxLimit => 'breeding/setBoxLimit';

  static String breedingGetAll(
    String? season,
  ) =>
      'breeding/getAll${season != null ? '?season=$season' : ''}';

  static String breedingGet(
    int? id,
  ) =>
      'breeding/$id';

  static String get breedingUpsert => 'breeding/upsert';

  static String breedingDelete(
    int? id,
  ) =>
      'breeding/delete${id != null ? '?id=$id' : ''}';

  static String breedingByBird(
    int? birdId,
    String? season,
  ) =>
      'breeding/byBird/$birdId${season != null ? '?season=$season' : ''}';

  /// region Foster Birds
  static String fosterBirdEggDates(int fosterBirdId) => 'foster-birds/$fosterBirdId/eggDates';
  static String fosterBirdAddEggDate(int fosterBirdId) => 'foster-birds/$fosterBirdId/addEggDate';
  static String fosterBirdRemoveEggDate(int fosterBirdId) => 'foster-birds/$fosterBirdId/removeEggDate';

  /// endregion Foster Birds

  ///region Dosage Tasks
  static String dosageTasksGetAll({
    String? status,
    String? dateFrom,
    String? dateTo,
    int? page,
  }) {
    final queryParams = <String, dynamic>{};
    if (status != null && status.isNotEmpty) queryParams['status'] = status;
    if (dateFrom != null && dateFrom.isNotEmpty) {
      queryParams['date_from'] = dateFrom;
    }
    if (dateTo != null && dateTo.isNotEmpty) {
      queryParams['date_to'] = dateTo;
    }
    if (page != null) queryParams['page'] = page;
    final queryString = queryParams.entries
        .map(
          (e) => '${e.key}=${Uri.encodeComponent(
            e.value.toString(),
          )}',
        )
        .join('&');
    return 'dosage-tasks/getAll${queryString.isNotEmpty ? '?$queryString' : ''}';
  }

  static String dosageTaskGet(int id) => 'dosage-tasks/$id';

  static String dosageTaskMarkCompleted(int id) => 'dosage-tasks/$id/markCompleted';

  static String dosageTaskMarkPending(int id) => 'dosage-tasks/$id/markPending';

  static String dosageTaskMarkSkipped(int id) => 'dosage-tasks/$id/markSkipped';

  ///endregion Dosage Tasks

  /// endregion Breeding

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

  static String get accountUpdate => 'user/profile';

  static String get sendMessage => 'sendMessage';

  static String get logout => 'logout';

  static String get changePassword => 'changePassword';
}

extension StringsExtension on String {
  String get toUrl => startsWith('http://') || startsWith('https://') ? this : '${AppUrls.serverStorageUrl}$this';
}
