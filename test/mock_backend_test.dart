// Proves that every mock endpoint returns payloads the app's real parsing
// code accepts (NetworkResponse.fromJson + DTO/model fromJson, and the
// controllers' hand-written `data['data'][...]` reads).

import 'package:birds_mobile/app/core/network/mock/mock_backend.dart';
import 'package:birds_mobile/app/core/network_response/network_response.dart';
import 'package:birds_mobile/app/core/values/constants/app_urls.dart';
import 'package:birds_mobile/app/features/@application/articles/model/artical.dart';
import 'package:birds_mobile/app/features/@application/articles/model/category.dart';
import 'package:birds_mobile/app/features/@application/auth/data/models/remote/auth_dto.dart';
import 'package:birds_mobile/app/features/@application/auth/domain/entities/mappers/auth_mappers.dart';
import 'package:birds_mobile/app/features/@application/birds/birds/models/bird.dart' show Bird, Marking, Pattern;
import 'package:birds_mobile/app/features/@application/birds/foster_schedule/data/models/foster_schedule_response.dart';
import 'package:birds_mobile/app/features/@application/breeding/domain/entities/best_pair.dart';
import 'package:birds_mobile/app/features/@application/breeding/domain/entities/breeding.dart';
import 'package:birds_mobile/app/features/@application/dashboard/presentation/dashboard/models/color/color_model.dart';
import 'package:birds_mobile/app/features/@application/dashboard/presentation/dashboard/models/parent/parent_model.dart';
import 'package:birds_mobile/app/features/@application/diseases/data/models/remote/response/disease_grouped_response_dto.dart';
import 'package:birds_mobile/app/features/@application/diseases/domain/entities/mappers/disease_mappers.dart';
import 'package:birds_mobile/app/features/@application/diseases/models/disease.dart';
import 'package:birds_mobile/app/features/@application/dosage_tasks/domain/models/dosage_task.dart';
import 'package:birds_mobile/app/features/@application/dosage_tasks/domain/models/dosage_tasks_response.dart';
import 'package:birds_mobile/app/features/@application/health_dashboard/models/health_dashboard.dart';
import 'package:birds_mobile/app/features/@application/health_dashboard/models/health_info.dart';
import 'package:birds_mobile/app/features/@application/pedigree/domain/models/pedigree_data_response.dart';
import 'package:birds_mobile/app/features/@application/preventions/data/models/remote/response/prevention_grouped_response_dto.dart';
import 'package:birds_mobile/app/features/@application/preventions/domain/entities/mappers/prevention_mappers.dart';
import 'package:birds_mobile/app/features/@application/preventions/models/prevention.dart';
import 'package:birds_mobile/app/features/@application/settings/data/models/remote/response/settings_general_response_dto.dart';
import 'package:birds_mobile/app/features/@application/vaccines/data/models/remote/response/vaccine_grouped_response_dto.dart';
import 'package:birds_mobile/app/features/@application/vaccines/domain/entities/mappers/vaccine_mappers.dart';
import 'package:birds_mobile/app/features/@application/vaccines/presentaion/model/vaccine.dart';
import 'package:birds_mobile/app/features/models/user.dart';
import 'package:flutter_test/flutter_test.dart';

final backend = MockBackend.instance;

/// Simulates the interceptor: splits the app's relative URL into path +
/// query, merges extra query parameters and calls the mock backend.
Future<Map<String, dynamic>> call(
  String method,
  String url, {
  Map<String, dynamic> body = const {},
  Map<String, dynamic> queryParameters = const {},
  int status = 200,
}) async {
  final uri = Uri.parse('${AppUrls.apiUrl}$url');
  final apiPath = Uri.parse(AppUrls.apiUrl).path;
  final query = <String, String>{
    ...uri.queryParameters,
    ...queryParameters.map((k, v) => MapEntry(k, '$v')),
  };
  final reply = await backend.handle(
    method: method,
    path: uri.path.substring(apiPath.length),
    query: query,
    body: body,
  );
  expect(reply.statusCode, status, reason: '$method $url -> ${reply.data}');
  expect(reply.data, isA<Map<String, dynamic>>());
  return reply.data as Map<String, dynamic>;
}

/// What the interceptor builds from dio FormData: String fields (repeated
/// keys collected into lists) and file fields as the 'file' placeholder.
Map<String, dynamic> form(Map<String, dynamic> map) => map.map((key, value) {
      if (value is List) return MapEntry(key, value.map((e) => '$e').toList());
      return MapEntry(key, value == null ? '' : '$value');
    });

void main() {
  setUp(() {
    backend.latency = Duration.zero;
    backend.reset();
  });

  group('settings & auth', () {
    test('info/get', () async {
      final r = NetworkResponse.fromJson<SettingsGeneralResponseDto>(await call('GET', AppUrls.settingsGeneral), SettingsGeneralResponseDto.fromJson);
      expect(r.isSuccess, isTrue);
      expect(r.data!.about, isNotEmpty);
      expect(r.data!.privacyPolicy, isNotEmpty);
      expect(r.data!.contactUsEmail, contains('@'));
    });

    test('login / register / forgot password parse as AuthDto', () async {
      for (final entry in {
        AppUrls.login: {'email': 'me@test.com', 'password': 'secret1'},
        AppUrls.register: {'name': 'Ali', 'email': 'ali@test.com', 'password': 'secret1', 'password_confirmation': 'secret1'},
        AppUrls.forgotPassword: {'email': 'ali@test.com'},
      }.entries) {
        final r = NetworkResponse.fromJson<AuthDto>(await call('POST', entry.key, body: form(entry.value)), AuthDto.fromJson);
        expect(r.isSuccess, isTrue);
        final domain = r.data!.toDomain;
        expect(domain.tokens.token, isNotEmpty);
        expect(domain.user.id, 1);
      }
    });

    test('register validation errors use 400', () async {
      final data = await call('POST', AppUrls.register, body: form({'name': 'A', 'email': 'a@b.c', 'password': '123456', 'password_confirmation': 'x'}), status: 400);
      expect(data['isSuccess'], isFalse);
      expect(data['message'], isNotEmpty);
    });

    test('profile update, change password, logout, send message', () async {
      await call('POST', AppUrls.login, body: form({'email': 'me@test.com', 'password': 'secret1'}));

      final profile = NetworkResponse.fromJson<User>(await call('PUT', AppUrls.accountUpdate, body: {'name': 'New Name', 'email': 'me@test.com'}), User.fromJson);
      expect(profile.data!.name, 'New Name');

      await call('POST', AppUrls.changePassword,
          body: form({'current_password': 'wrong', 'new_password': 'abcdef1', 'new_password_confirmation': 'abcdef1'}), status: 400);
      final changed = NetworkResponse.fromJson<User>(
        await call('POST', AppUrls.changePassword,
            body: form({'current_password': 'secret1', 'new_password': 'abcdef1', 'new_password_confirmation': 'abcdef1'})),
        User.fromJson,
      );
      expect(changed.isSuccess, isTrue);

      expect(NetworkResponse.fromJson(await call('POST', AppUrls.logout), null).isSuccess, isTrue);
      expect(NetworkResponse.fromJson(await call('POST', AppUrls.sendMessage, body: form({'message': 'مرحبا'})), null).isSuccess, isTrue);
      await call('POST', AppUrls.sendMessage, body: form({'message': ''}), status: 400);
    });
  });

  group('lookups', () {
    test('colors, color modifiers, markings, patterns, parents', () async {
      final colors = NetworkResponse.fromJson<ColorModel>(await call('GET', AppUrls.colors), ColorModel.fromJson);
      expect(colors.dataList.length, greaterThanOrEqualTo(10));
      final modifiers = NetworkResponse.fromJson<ColorModel>(await call('GET', AppUrls.colorModifiers), ColorModel.fromJson);
      expect(modifiers.dataList, isNotEmpty);
      final markings = NetworkResponse.fromJson<Marking>(await call('GET', AppUrls.markings), Marking.fromJson);
      expect(markings.dataList.first.name['ar'], isNotEmpty);
      final patterns = NetworkResponse.fromJson<Pattern>(await call('GET', AppUrls.patterns), Pattern.fromJson);
      expect(patterns.dataList, isNotEmpty);
      final parents = NetworkResponse.fromJson<ParentModel>(await call('GET', AppUrls.parents), ParentModel.fromJson);
      expect(parents.data!.cocks, isNotEmpty);
      expect(parents.data!.hens, isNotEmpty);
    });
  });

  group('birds', () {
    test('getAll pages, filters and parses', () async {
      final page1 = NetworkResponse.fromJson<Bird>(await call('GET', AppUrls.birdsGetAll(1, null, null, null, null, null, 0)), Bird.fromJson);
      expect(page1.dataList.length, MockBackend.birdsPageSize);
      expect(page1.dataList.every((b) => !b.isFoster), isTrue);
      expect(page1.paging!.totalPages, 3);
      expect(page1.paging!.pageNumber < page1.paging!.totalPages, isTrue);

      final page3 = NetworkResponse.fromJson<Bird>(await call('GET', AppUrls.birdsGetAll(3, null, null, null, null, null, 0)), Bird.fromJson);
      expect(page3.dataList.length, 1);
      expect(page3.paging!.pageNumber, page3.paging!.totalPages);

      final fosters = NetworkResponse.fromJson<Bird>(await call('GET', AppUrls.birdsGetAll(1, null, null, null, null, null, 1)), Bird.fromJson);
      expect(fosters.dataList.length, 3);
      expect(fosters.dataList.every((b) => b.isFoster), isTrue);

      final hens2025 = NetworkResponse.fromJson<Bird>(await call('GET', AppUrls.birdsGetAll(1, null, 'Hen', null, null, 2025, 0)), Bird.fromJson);
      expect(hens2025.dataList.map((e) => e.id).toSet(), {14, 16, 17});

      final sick = NetworkResponse.fromJson<Bird>(await call('GET', AppUrls.birdsGetAll(1, null, null, 'sick', null, null, 0)), Bird.fromJson);
      expect(sick.dataList.map((e) => e.id).toSet(), {12, 17});

      final search = NetworkResponse.fromJson<Bird>(await call('GET', AppUrls.birdsGetAll(1, '402201', null, null, null, null, 0)), Bird.fromJson);
      expect(search.dataList.single.id, 18);
      expect(search.dataList.single.sire!.id, 13);
      expect(search.dataList.single.color!.name['ar'], isNotEmpty);

      // birds_sheet: no page → everything in one go.
      final sheet = NetworkResponse.fromJson<Bird>(await call('GET', AppUrls.birdsGetAll(null, null, 'Cock', null, null, null, null)), Bird.fromJson);
      expect(sheet.dataList.length, 10);
    });

    test('get, create (form data), update and delete', () async {
      final bird = NetworkResponse.fromJson<Bird>(await call('GET', AppUrls.birdsGet(18)), Bird.fromJson).data!;
      expect(bird.ringNumber, 'TR-26-402201');
      expect(bird.dam!.id, 16);
      expect(bird.markings, isNotEmpty);

      final foster = NetworkResponse.fromJson<Bird>(await call('GET', AppUrls.birdsGet(22)), Bird.fromJson).data!;
      expect(foster.isFoster, isTrue);
      expect(foster.eggDates, isNotEmpty);
      expect(foster.fosterHistory, isNotEmpty);
      expect(foster.fosterYoungsters, isNotEmpty);

      final created = await call('POST', AppUrls.postBird,
          body: form({
            'id': null,
            'hatch_year': 2026,
            'ring_number': 'TR-26-999001',
            'sex': 'Hen',
            'color_id': 3,
            'color_modifier_id': null,
            'status': 'Healthy',
            'remarks': 'جديدة',
            'markings[]': [1, 2],
            'patterns[]': [3],
            'remove_images[]': <int>[],
            'images[]': ['file'],
            'primary_image': 1,
            'sire_id': 13,
            'dam_id': 16,
            'is_foster': 0,
            'cage_number': 40,
          }));
      expect(NetworkResponse.fromJson(created, null).isSuccess, isTrue);
      final newBird = Bird.fromJson(created['data'] as Map<String, dynamic>);
      expect(newBird.markings.map((e) => e.id), [1, 2]);
      expect(newBird.sire!.id, 13);
      expect(newBird.images.length, 1);

      await call('POST', AppUrls.postBird, body: form({'ring_number': 'TR-26-999001', 'sex': 'Cock', 'is_foster': 0}), status: 400);

      final updated = await call('POST', AppUrls.postBird, body: form({'id': newBird.id, 'ring_number': 'TR-26-999001', 'sex': 'Hen', 'status': 'Sick', 'is_foster': 0}));
      expect(Bird.fromJson(updated['data'] as Map<String, dynamic>).status, 'Sick');

      final fosterCreated = await call('POST', AppUrls.postBird,
          body: form({'id': null, 'cage_number': 34, 'color_id': 9, 'status': 'Healthy', 'male_ring_number': 'M-1', 'hen_ring_number': 'H-1', 'remarks': null, 'is_foster': 1}));
      expect(Bird.fromJson(fosterCreated['data'] as Map<String, dynamic>).isFoster, isTrue);

      final deleted = NetworkResponse.fromJson<Never>(await call('DELETE', AppUrls.deleteBird(newBird.id)), null);
      expect(deleted.isSuccess, isTrue);
      expect(deleted.data, isNull);
      await call('GET', AppUrls.birdsGet(newBird.id), status: 404);
    });
  });

  group('pedigree', () {
    test('getAll and 3-generation tree', () async {
      final raw = await call('GET', AppUrls.pedigreeGetAll(1, '', '', '', null, null, 12));
      final list = NetworkResponse.fromJson<Bird>(raw, Bird.fromJson);
      expect(list.dataList.length, 12);
      expect(list.paging!.totalPages, 2);

      final tree = NetworkResponse.fromJson<PedigreeDataResponse>(await call('GET', AppUrls.pedigreeGetTree(18, 3)), PedigreeDataResponse.fromJson).data!;
      expect(tree.bird.ringNumber, 'TR-26-402201');
      expect(tree.data.sire!.ringNumber, 'TR-25-311402');
      expect(tree.data.sire!.sire!.sire!.id, 1); // great-grandsire
      expect(tree.data.dam!.dam!.dam!.id, 8); // great-granddam
      expect(tree.data.colorNameMap!['ar'], isNotEmpty);
    });

    test('ancestors and achievements', () async {
      final added = await call('POST', 'pedigree/9/addAchievement', body: {'title': 'Test', 'year': 2026});
      final id = (added['data'] as Map)['id'];
      await call('PUT', 'pedigree/9/achievements/$id', body: {'rank': '2'});
      await call('DELETE', 'pedigree/9/achievements/$id');
      final ancestor = await call('POST', 'pedigree/18/addAncestor', body: {'position': 'sire_sire', 'ring_number': 'X-1'});
      await call('DELETE', 'pedigree/18/ancestors/${(ancestor['data'] as Map)['id']}');
      final details = await call('GET', 'pedigree/9');
      expect(((details['data'] as Map)['achievements'] as List).length, 2);
    });
  });

  group('foster', () {
    test('schedule, egg dates, release', () async {
      var schedule = FosterScheduleResponse.fromJson(await call('GET', AppUrls.fosterScheduleGetAll(null)));
      expect(schedule.isSuccess, isTrue);
      expect(schedule.data!.fosterSchedule.length, 3);
      expect(schedule.data!.years, contains(2025));
      expect(schedule.data!.fosterSchedule.map((e) => e.status).toSet(), {'available', 'too_old', 'no_egg_data'});
      expect(schedule.data!.fosterSchedule.first.isUsed, isTrue);

      final today = DateTime.now();
      final ymd = '${today.year}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}';
      expect(NetworkResponse.fromJson(await call('POST', AppUrls.fosterBirdAddEggDate(24), body: {'egg_date': ymd}), null).isSuccess, isTrue);
      await call('POST', AppUrls.fosterBirdAddEggDate(24), body: {'egg_date': ymd}, status: 400);

      // Breeding upsert screen reads data['data']['egg_dates'] / ['breeding_id'].
      final eggDates = await call('GET', AppUrls.fosterBirdEggDates(24));
      expect((eggDates['data']['egg_dates'] as List).map((e) => e.toString()), [ymd]);
      expect(int.tryParse(eggDates['data']['breeding_id']?.toString() ?? ''), isNull);
      final fosterOfPair = await call('GET', AppUrls.fosterBirdEggDates(22));
      expect(int.tryParse(fosterOfPair['data']['breeding_id']?.toString() ?? ''), 8);

      await call('POST', AppUrls.fosterBirdRemoveEggDate(24), body: {'egg_date': ymd});
      await call('PUT', AppUrls.fosterBirdEggDates(24), body: {
        'egg_dates': [ymd]
      });
      expect(NetworkResponse.fromJson(await call('POST', AppUrls.fosterScheduleReleaseEgg(22)), null).isSuccess, isTrue);

      schedule = FosterScheduleResponse.fromJson(await call('GET', AppUrls.fosterScheduleGetAll(null)));
      expect(schedule.data!.fosterSchedule.firstWhere((e) => e.bird.id == 22).isUsed, isFalse);
      expect(schedule.data!.fosterSchedule.firstWhere((e) => e.bird.id == 24).status, 'available');

      await call('GET', AppUrls.fosterScheduleAvailableBirds(2026));
    });
  });

  group('breeding', () {
    /// Mirrors BreedingListController.getBreedingRecords parsing.
    ({List<Breeding> records, int totalPairs, int totalYoungsters, double avg, List<BestPair> best, int? boxLimit}) parseList(dynamic data) {
      final List<dynamic> recordsRaw = data['data']?['breeding_records'] ?? [];
      final records = recordsRaw.map((e) => Breeding.fromJson(e as Map<String, dynamic>)).toList();
      final stats = data['data']?['statistics'];
      final List<dynamic> bestRaw = data['data']?['best_pairs'] ?? [];
      return (
        records: records,
        totalPairs: int.tryParse(stats?['total_pairs']?.toString() ?? '') ?? -1,
        totalYoungsters: int.tryParse(stats?['total_youngsters']?.toString() ?? '') ?? -1,
        avg: double.tryParse(stats?['avg_youngsters_per_pair']?.toString() ?? '') ?? -1,
        best: bestRaw.map((e) => BestPair.fromJson(e)).toList(),
        boxLimit: int.tryParse(data['data']?['box_limit']?.toString() ?? ''),
      );
    }

    test('getAll / byBird / get', () async {
      final all = parseList(await call('GET', AppUrls.breedingGetAll('all')));
      expect(all.records.length, 8);
      expect(all.totalPairs, 8);
      expect(all.totalYoungsters, 9);
      expect(all.avg, closeTo(1.13, 0.01));
      expect(all.best.first.pairKey, isNotEmpty);
      expect(all.best.first.cockBird, isNotNull);

      final season2025 = parseList(await call('GET', AppUrls.breedingGetAll('2025')));
      expect(season2025.records.length, 4);
      expect(season2025.boxLimit, 12);
      expect(season2025.records.first.cockBird!.ringNumber, isNotEmpty);
      expect(season2025.records.first.youngster1, isNotNull);

      final byBird = parseList(await call('GET', AppUrls.breedingByBird(9, 'all')));
      expect(byBird.records.length, 3);

      final one = await call('GET', AppUrls.breedingGet(2));
      final record = Breeding.fromJson(one['data']);
      expect(record.firstEggFosterId, 22);
      expect(record.firstEggFoster!.isFoster, isTrue);
      expect(record.youngstersCount, 2);
      expect(record.pairStatus, 'successful');
    });

    test('create data, upsert, box limit, youngster, delete', () async {
      // Mirrors BreedingUpsertController.getInitialData parsing.
      final create = await call('GET', AppUrls.breedingCreate(2026));
      final responseData = create['data'];
      final seasons = (responseData['years'] as List?)?.map((e) => int.tryParse(e.toString()) ?? 0).toList() ?? [];
      final boxes = (responseData['boxes'] as List?)?.map((e) => int.tryParse(e.toString()) ?? 0).toList() ?? [];
      final cocks = (responseData['cock_birds'] as List).map((e) => Bird.fromJson(e as Map<String, dynamic>)).toList();
      final hens = (responseData['hen_birds'] as List).map((e) => Bird.fromJson(e as Map<String, dynamic>)).toList();
      final fosters = (responseData['foster_birds'] as List).map((e) => Bird.fromJson(e as Map<String, dynamic>)).toList();
      expect(seasons, containsAll([2026, 2025]));
      expect(boxes.length, 16);
      expect(cocks.every((b) => b.sex == 'Cock'), isTrue);
      expect(hens.every((b) => b.sex == 'Hen'), isTrue);
      expect(fosters.length, 3);
      expect(responseData['default_dates']['first_egg_date'], isA<String>());

      final saved = await call('POST', AppUrls.breedingUpsert, body: {
        'breeding_season': 2026,
        'box_number': '9',
        'cock_bird_id': 18,
        'hen_bird_id': 21,
        'pair_status': 'in_progress',
        'mating_date': '2026-12-01',
        'first_egg_date': '2026-12-09',
        'second_egg_date': '2026-12-11',
        'first_egg_hatch_date': '2026-12-27',
        'second_egg_hatch_date': '2026-12-29',
        'first_egg_foster_id': 24,
        'second_egg_foster_id': null,
        'health_observations': null,
        'behavior_notes': null,
        'compatibility_notes': null,
        'notes': 'زوج جديد',
      });
      final newRecord = Breeding.fromJson(saved['data']);
      expect(newRecord.boxNumber, '9');
      expect(newRecord.firstEggFosterId, 24);

      await call('POST', AppUrls.breedingUpsert, body: {'breeding_season': 2026, 'box_number': '1', 'cock_bird_id': 0, 'hen_bird_id': 21}, status: 400);

      final youngster = await call('POST', 'breeding/${newRecord.id}/addYoungster', body: {'ring_number': 'TR-26-777001', 'sex': 'Hen'});
      expect(Breeding.fromJson(youngster['data']).youngstersCount, 1);

      await call('POST', AppUrls.breedingSetBoxLimit, body: {'season': 2026, 'box_limit': 5}, status: 400);
      await call('POST', AppUrls.breedingSetBoxLimit, body: {'season': 2026, 'box_limit': 20});
      expect(parseList(await call('GET', AppUrls.breedingGetAll('2026'))).boxLimit, 20);

      await call('POST', AppUrls.breedingDelete(newRecord.id));
      await call('GET', AppUrls.breedingGet(newRecord.id), status: 404);
    });
  });

  group('health', () {
    test('dashboard and predefined items', () async {
      final dashboard = NetworkResponse.fromJson<HealthDashboard>(await call('GET', AppUrls.healthDashboardGetAll()), HealthDashboard.fromJson).data!;
      expect(dashboard.upcomingVaccines, isNotEmpty);
      expect(dashboard.upcomingPreventions, isNotEmpty);
      expect(dashboard.activeDiseases.length, 2);
      expect(dashboard.statistics.totalBirds, greaterThan(10));

      final forBird = NetworkResponse.fromJson<HealthDashboard>(await call('GET', AppUrls.healthDashboardGetAll(birdId: 12)), HealthDashboard.fromJson).data!;
      expect(forBird.activeDiseases.single.bird.id, 12);

      final info = NetworkResponse.fromJson<HealthInfo>(await call('GET', AppUrls.healthPredefinedItems()), HealthInfo.fromJson).data!;
      expect(info.vaccineTypes, isNotEmpty);
      expect(info.diseaseTypes, isNotEmpty);
      expect(info.preventionTypes, isNotEmpty);
    });

    test('vaccines grouped list, upsert (app DTO), get, delete', () async {
      var grouped = NetworkResponse.fromJson<VaccineGroupedResponseDto>(await call('GET', AppUrls.vaccineGetAll(null, null, null)), VaccineGroupedResponseDto.fromJson);
      var flat = grouped.dataList.toDomain();
      expect(flat.length, 9);
      expect(flat.every((v) => v.bird != null && v.vaccineType?.name['ar']?.isNotEmpty == true), isTrue);

      final body = Vaccine.defaultObj()
          .copyWith(vaccineTypeId: 2, administeredAt: DateTime(2026, 12, 20), frequency: 'monthly', notes: 'test')
          .toDto(birdIds: [18, 19]).toJson();
      expect(NetworkResponse.fromJson(await call('POST', AppUrls.vaccineUpsert, body: body), null).isSuccess, isTrue);
      grouped = NetworkResponse.fromJson<VaccineGroupedResponseDto>(await call('GET', AppUrls.vaccineGetAll(null, null, 18)), VaccineGroupedResponseDto.fromJson);
      flat = grouped.dataList.toDomain();
      expect(flat.length, 2);

      final one = NetworkResponse.fromJson<Vaccine>(await call('GET', AppUrls.vaccineGet(flat.first.id)), Vaccine.fromJson).data!;
      expect(one.birdId, 18);
      final updateBody = one.copyWith(notes: 'updated').toDto(birdIds: [18]).toJson();
      await call('POST', AppUrls.vaccineUpsert, body: updateBody);

      expect(NetworkResponse.fromJson<Never>(await call('DELETE', AppUrls.deleteVaccine(one.id)), null).isSuccess, isTrue);
      await call('POST', AppUrls.vaccineUpsert, body: Vaccine.defaultObj().toDto(birdIds: [18]).toJson(), status: 400);
    });

    test('diseases grouped list, upsert (app DTO), delete', () async {
      final grouped = NetworkResponse.fromJson<DiseaseGroupedResponseDto>(await call('GET', AppUrls.diseaseGetAll(null, null)), DiseaseGroupedResponseDto.fromJson);
      final flat = grouped.dataList.toDomain();
      expect(flat.length, 4);
      expect(flat.every((d) => d.diseaseType != null && d.bird != null), isTrue);

      final body = Disease.defaultObj()
          .copyWith(diseaseTypeId: 1, diagnosedAt: DateTime(2026, 12, 21), symptoms: 'x', treatment: 'y', dosage: '1', frequency: 'daily')
          .toDto(birdIds: [20]).toJson();
      expect(NetworkResponse.fromJson(await call('POST', AppUrls.diseaseUpsert, body: body), null).isSuccess, isTrue);
      final forBird = NetworkResponse.fromJson<DiseaseGroupedResponseDto>(await call('GET', AppUrls.diseaseGetAll(null, 20)), DiseaseGroupedResponseDto.fromJson);
      final created = forBird.dataList.toDomain().single;
      NetworkResponse.fromJson<Disease>(await call('GET', AppUrls.diseaseGet(created.id)), Disease.fromJson);
      expect(NetworkResponse.fromJson<Never>(await call('DELETE', AppUrls.deleteDisease(created.id)), null).isSuccess, isTrue);
    });

    test('preventions grouped list, upsert (app DTO), delete', () async {
      final grouped = NetworkResponse.fromJson<PreventionGroupedResponseDto>(await call('GET', AppUrls.preventionsGetAll(null, null, null)), PreventionGroupedResponseDto.fromJson);
      final flat = grouped.dataList.toDomain();
      expect(flat.length, 7);
      expect(flat.every((p) => p.preventionType != null && p.bird != null), isTrue);

      final body = Prevention.defaultObj()
          .copyWith(preventionTypeId: 2, administeredAt: DateTime(2026, 12, 22), dosage: 'قرص', frequency: 'bimonthly')
          .toDto(birdIds: [9, 10]).toJson();
      expect(NetworkResponse.fromJson(await call('POST', AppUrls.preventionUpsert, body: body), null).isSuccess, isTrue);
      final one = NetworkResponse.fromJson<Prevention>(await call('GET', AppUrls.preventionGet(1)), Prevention.fromJson).data!;
      expect(one.preventionTypeId, 1);
      expect(NetworkResponse.fromJson<Never>(await call('DELETE', AppUrls.deletePrevention(1)), null).isSuccess, isTrue);
    });
  });

  group('dosage tasks', () {
    test('getAll, filters, get, mark completed/pending/skipped', () async {
      final all = NetworkResponse.fromJson<DosageTasksResponse>(await call('GET', AppUrls.dosageTasksGetAll(page: 1)), DosageTasksResponse.fromJson).data!;
      expect(all.tasks.length, MockBackend.dosagePageSize);
      expect(all.total, 16);
      expect(all.lastPage, 2);
      expect(all.stats.total, 16);
      expect(all.stats.overdue, greaterThan(0));
      expect(all.stats.completed, 3);
      expect(all.stats.skipped, 2);
      expect(all.tasks.first.tasks, isNotEmpty);
      expect(all.tasks.first.title, isNotEmpty);

      final overdue = NetworkResponse.fromJson<DosageTasksResponse>(await call('GET', AppUrls.dosageTasksGetAll(status: 'overdue')), DosageTasksResponse.fromJson).data!;
      expect(overdue.tasks.every((t) => t.status == 'overdue'), isTrue);

      final today = DateTime.now();
      final ymd = '${today.year}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}';
      final todays = NetworkResponse.fromJson<DosageTasksResponse>(await call('GET', AppUrls.dosageTasksGetAll(dateFrom: ymd, dateTo: ymd)), DosageTasksResponse.fromJson).data!;
      expect(todays.tasks.length, 3);

      final task = NetworkResponse.fromJson<DosageTask>(await call('GET', AppUrls.dosageTaskGet(4)), DosageTask.fromJson).data!;
      expect(task.diseaseRecord, isNotNull);
      expect(task.tasks.single.diseaseRecord!.bird!.id, 12);

      final completed = NetworkResponse.fromJson<DosageTask>(await call('POST', AppUrls.dosageTaskMarkCompleted(4), body: {'notes': 'done'}), DosageTask.fromJson).data!;
      expect(completed.status, 'completed');
      expect(completed.completedAt, isNotNull);
      final skipped = NetworkResponse.fromJson<DosageTask>(await call('POST', AppUrls.dosageTaskMarkSkipped(4)), DosageTask.fromJson).data!;
      expect(skipped.status, 'skipped');
      final pending = NetworkResponse.fromJson<DosageTask>(await call('POST', AppUrls.dosageTaskMarkPending(7)), DosageTask.fromJson).data!;
      expect(pending.status, 'overdue'); // due yesterday

      final vaccineTask = NetworkResponse.fromJson<DosageTask>(await call('GET', AppUrls.dosageTaskGet(14)), DosageTask.fromJson).data!;
      expect(vaccineTask.vaccinationRecord, isNotNull);
      expect(vaccineTask.birdsCount, 2);
      final preventionTask = NetworkResponse.fromJson<DosageTask>(await call('GET', AppUrls.dosageTaskGet(10)), DosageTask.fromJson).data!;
      expect(preventionTask.preventionRecord, isNotNull);
    });
  });

  group('information hub', () {
    test('categories, articles (filtered), article details', () async {
      final categories = NetworkResponse.fromJson<Category>(await call('GET', AppUrls.categoriesGetAll()), Category.fromJson);
      expect(categories.dataList.length, 5);
      expect(categories.dataList.first.articlesCount, isNotEmpty);

      final articles = NetworkResponse.fromJson<Article>(await call('GET', AppUrls.articlesGetAll(perPage: 1)), Article.fromJson);
      expect(articles.dataList.length, 8);
      expect(articles.dataList.first.title['ar'], isNotEmpty);
      expect(articles.dataList.first.content['en'], isNotEmpty);

      final health = NetworkResponse.fromJson<Article>(await call('GET', AppUrls.articlesGetAll(perPage: 1, categoryId: 3)), Article.fromJson);
      expect(health.dataList.length, 2);
      expect(health.dataList.every((a) => a.category.id == 3), isTrue);

      final details = NetworkResponse.fromJson<Article>(await call('GET', AppUrls.articlesGet(idOrSlug: 4)), Article.fromJson).data!;
      expect(details.slug, 'canker-trichomoniasis');
      expect(details.imageUrl, startsWith('https://'));
      await call('GET', AppUrls.articlesGet(idOrSlug: 999), status: 404);
    });
  });

  test('unknown route returns 404 envelope', () async {
    final data = await call('GET', 'nope/nothing', status: 404);
    expect(data['isSuccess'], isFalse);
    expect(data['key'], 'not_found');
    expect(data['message'], contains('nope/nothing'));
  });
}
