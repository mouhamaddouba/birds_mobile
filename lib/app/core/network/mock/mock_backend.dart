// In-memory mock backend for the BirdMatch API (`AppUrls.apiUrl`).
//
// The real server is unreachable, so a Dio interceptor short-circuits every
// request and asks [MockBackend.handle] for the answer. All responses use the
// envelope the app parses with `NetworkResponse.fromJson`:
//   { isSuccess, key, message, data, paging? }
// and the exact payload shapes that the app's DTOs / controllers read (when
// the Postman collection and the Dart parsing code disagree, the Dart code
// wins).
//
// The dataset is a coherent pigeon loft (the app's data model is a pigeon
// fancier's: two eggs per pair, 17–18 day incubation, bar/checker patterns,
// PMV vaccines, foster pairs): 21 ringed birds over four generations
// (2023 → 2026) so pedigrees have three full generations, three foster pairs,
// eight breeding records over the 2025 and 2026 seasons, vaccine / disease /
// prevention records, dosage tasks around today, articles and settings.
//
// State lives in memory and every mutation (upsert, delete, mark task, egg
// dates, box limit, youngsters, profile, ...) is applied to it, so screens
// stay consistent within a session. Call [MockBackend.reset] to re-seed.

import 'dart:convert';
import 'dart:math' as math;

import 'mock_seed_data.dart';

/// A mock HTTP reply: status code plus decoded JSON body.
class MockReply {
  final int statusCode;
  final dynamic data;

  const MockReply(this.statusCode, this.data);
}

class MockBackend {
  MockBackend._() {
    _seed();
  }

  static final MockBackend instance = MockBackend._();

  /// Artificial network latency so loading states and animations are visible.
  Duration latency = const Duration(milliseconds: 350);

  /// When true, some birds get photos (absolute https URLs).
  ///
  /// NOTE: the app renders bird photos with `imagePath.toUrl`, which prefixes
  /// `AppUrls.serverStorageUrl`; absolute URLs only display if `toUrl` passes
  /// `http(s)://` strings through unchanged.
  bool withBirdImages = true;

  /// Page size of `birds/getAll` (the app always sends `page`).
  static const int birdsPageSize = 10;

  /// Page size of `dosage-tasks/getAll`.
  static const int dosagePageSize = 10;

  ///region State

  late DateTime _today;
  int _seq = 1000;

  Map<String, dynamic> _user = {};
  String? _password;

  final Map<int, Map<String, dynamic>> _birds = {};
  final Map<int, Map<String, dynamic>> _breedings = {};
  final Map<int, int> _boxLimits = {};
  final Map<int, Map<String, dynamic>> _vaccines = {};
  final Map<int, Map<String, dynamic>> _diseases = {};
  final Map<int, Map<String, dynamic>> _preventions = {};
  final Map<int, Map<String, dynamic>> _tasks = {};
  final Map<int, List<Map<String, dynamic>>> _ancestors = {};
  final Map<int, List<Map<String, dynamic>>> _achievements = {};
  final List<Map<String, dynamic>> _messages = [];

  int _id() => ++_seq;

  DateTime _day(int offset) => _today.add(Duration(days: offset));

  ///endregion State

  /// Re-creates the whole dataset.
  void reset() => _seed();

  ///region Entry point

  Future<MockReply> handle({
    required String method,
    required String path,
    required Map<String, String> query,
    required Map<String, dynamic> body,
  }) async {
    if (latency > Duration.zero) {
      await Future<void>.delayed(latency);
    }

    final normalizedPath = _normalizePath(path);
    final upperMethod = method.toUpperCase();

    MockReply? reply;
    try {
      reply = _route(upperMethod, normalizedPath, query, body);
    } catch (error) {
      reply = MockReply(500, {
        'isSuccess': false,
        'key': 'mock_error',
        'message': 'Mock backend error on $upperMethod $normalizedPath: $error',
        'data': null,
      });
    }

    reply ??= MockReply(404, {
      'isSuccess': false,
      'key': 'not_found',
      'message': 'Route not found in mock backend: $normalizedPath',
      'data': null,
    });

    // Round-trip through JSON so the app gets exactly what a real network
    // response would decode to (Map<String, dynamic> / List<dynamic>) and so
    // callers can never mutate the in-memory state by reference.
    return MockReply(reply.statusCode, _jsonClone(reply.data));
  }

  String _normalizePath(String path) {
    var p = path.trim();
    final q = p.indexOf('?');
    if (q >= 0) p = p.substring(0, q);
    final apiIndex = p.indexOf('api/v1/');
    if (apiIndex >= 0) p = p.substring(apiIndex + 'api/v1/'.length);
    while (p.startsWith('/')) {
      p = p.substring(1);
    }
    while (p.endsWith('/')) {
      p = p.substring(0, p.length - 1);
    }
    return p;
  }

  MockReply? _route(String m, String path, Map<String, String> q, Map<String, dynamic> b) {
    final s = path.split('/');
    final n = s.length;

    switch (s.first) {
      case 'info':
        if (path == 'info/get') return _ok(MockSeed.generalSettings());
        if (path == 'info/categories/getAll') return _categoriesGetAll();
        if (path == 'info/articles/getAll') return _articlesGetAll(q);
        if (path == 'info/articles/get') return _articleGet(q['id_or_slug'] ?? q['id'] ?? q['slug']);
        if (path == 'info/articles/featured') return _ok(_articleList().take(3).toList());
        if (path == 'info/articles/search') return _articlesGetAll({'search': q['q'] ?? q['search'] ?? ''});
        if (path == 'info/stats') {
          return _ok({
            'total_articles': MockSeed.articles.length,
            'total_categories': MockSeed.categories.length,
          });
        }
        if (n == 4 && s[1] == 'categories' && s[3] == 'articles') {
          final cat = MockSeed.categories.where((c) => c['slug'] == s[2] || '${c['id']}' == s[2]);
          if (cat.isEmpty) return _notFound('التصنيف غير موجود');
          return _articlesGetAll({'categoryId': '${cat.first['id']}'});
        }
        return null;

      case 'auth':
        if (path == 'auth/login') return _login(b);
        if (path == 'auth/register') return _register(b);
        if (path == 'auth/forgotPassword' || path == 'auth/forgot-password') return _forgotPassword(b);
        if (path == 'auth/logout') return _ok(null, message: 'تم تسجيل الخروج');
        if (path == 'auth/user') return _ok(_userJson());
        return null;

      case 'logout':
        return _ok(null, message: 'تم تسجيل الخروج');

      case 'user':
        if (path == 'user/profile') return m == 'GET' ? _ok(_userJson()) : _updateProfile(b);
        if (path == 'user/password') return _changePassword(b);
        if (path == 'user/email/change') return _ok(null, message: 'تم إرسال رابط التأكيد إلى بريدك الجديد');
        return null;

      case 'changePassword':
        return _changePassword(b);

      case 'sendMessage':
        return _sendMessage(b);

      case 'birds':
        return _routeBirds(m, s, q, b);

      case 'pedigree':
        return _routePedigree(m, s, q, b);

      case 'foster-schedule':
        if (path == 'foster-schedule/getAll') return _fosterSchedule(q);
        if (path == 'foster-schedule/availableBirds') return _fosterAvailable(q);
        if (n == 3 && s[2] == 'releaseEgg') return _releaseEgg(_i(s[1]));
        return null;

      case 'foster-birds':
        if (n == 3 && s[2] == 'eggDates') {
          return m == 'PUT' || m == 'POST' ? _putEggDates(_i(s[1]), b) : _getEggDates(_i(s[1]));
        }
        if (n == 3 && s[2] == 'addEggDate') return _addEggDate(_i(s[1]), b);
        if (n == 3 && s[2] == 'removeEggDate') return _removeEggDate(_i(s[1]), b);
        return null;

      case 'breeding':
        return _routeBreeding(m, s, q, b);

      case 'dosage-tasks':
        if (path == 'dosage-tasks/getAll') return _dosageGetAll(q);
        if (n == 2) return _dosageGet(_i(s[1]));
        if (n == 3 && s[2] == 'markCompleted') return _dosageMark(_i(s[1]), 'completed', b);
        if (n == 3 && s[2] == 'markPending') return _dosageMark(_i(s[1]), 'pending', b);
        if (n == 3 && s[2] == 'markSkipped') return _dosageMark(_i(s[1]), 'skipped', b);
        return null;

      case 'health':
        return _routeHealth(m, s, q, b);
    }
    return null;
  }

  ///endregion Entry point

  ///region Envelope helpers

  MockReply _ok(dynamic data, {String message = 'تمت العملية بنجاح', Map<String, dynamic>? paging}) => MockReply(200, {
        'isSuccess': true,
        'key': 'success',
        'message': message,
        'data': data,
        if (paging != null) 'paging': paging,
      });

  /// Validation / business error. Uses HTTP 400 so controllers that do not
  /// check `isSuccess` still show the message through ApiCaller's 400 path.
  MockReply _fail(String message, {String key = 'validation_error'}) => MockReply(400, {
        'isSuccess': false,
        'key': key,
        'message': message,
        'data': null,
      });

  MockReply _notFound(String message) => MockReply(404, {
        'isSuccess': false,
        'key': 'not_found',
        'message': message,
        'data': null,
      });

  Map<String, dynamic> _paging(int total, int page, int size) {
    final totalPages = math.max(1, (total / size).ceil());
    final firstItem = total == 0 ? 0 : (page - 1) * size + 1;
    final lastItem = total == 0 ? 0 : math.min(page * size, total);
    return {
      'totalRecords': total,
      'pageSize': size,
      'pageNumber': page,
      'firstPage': 1,
      'lastPage': totalPages,
      'previousPage': page > 1 ? page - 1 : -1,
      'nextPage': page < totalPages ? page + 1 : -1,
      'totalPages': totalPages,
      'firstItem': firstItem,
      'lastItem': lastItem,
      'withPaging': true,
    };
  }

  List<T> _slice<T>(List<T> items, int page, int size) {
    final start = (page - 1) * size;
    if (start >= items.length || start < 0) return <T>[];
    return items.sublist(start, math.min(start + size, items.length));
  }

  static dynamic _jsonClone(dynamic data) => data == null ? null : jsonDecode(jsonEncode(data));

  ///endregion Envelope helpers

  ///region Value helpers

  static String? _s(dynamic v) {
    if (v == null) return null;
    if (v is List) return v.isEmpty ? null : _s(v.last);
    final s = v.toString().trim();
    if (s.isEmpty || s == 'null') return null;
    return s;
  }

  static int? _i(dynamic v) {
    if (v is int) return v;
    if (v is num) return v.toInt();
    final s = _s(v);
    if (s == null) return null;
    return int.tryParse(s) ?? double.tryParse(s)?.toInt();
  }

  static bool _flag(dynamic v) {
    if (v is bool) return v;
    final s = _s(v)?.toLowerCase();
    return s == '1' || s == 'true' || s == 'yes';
  }

  /// Parses a date (`YYYY-MM-DD`, ISO 8601, ...) and keeps the calendar day.
  static DateTime? _d(dynamic v) {
    final s = _s(v);
    if (s == null) return null;
    final d = DateTime.tryParse(s);
    if (d == null) return null;
    return DateTime(d.year, d.month, d.day);
  }

  /// Collects integer ids sent as `key`, `key[]`, `key[0]`, `key[][]`, a
  /// List, a comma separated string or a JSON array string.
  static List<int> _ids(Map<String, dynamic> body, String key) {
    final out = <int>[];

    void add(dynamic v) {
      if (v == null) return;
      if (v is List) {
        v.forEach(add);
        return;
      }
      if (v is num) {
        out.add(v.toInt());
        return;
      }
      final s = v.toString().trim();
      if (s.isEmpty || s == 'file') return;
      if (s.startsWith('[')) {
        try {
          add(jsonDecode(s));
          return;
        } catch (_) {}
      }
      for (final part in s.split(',')) {
        final id = int.tryParse(part.trim());
        if (id != null) out.add(id);
      }
    }

    for (final entry in body.entries) {
      if (entry.key == key || entry.key.startsWith('$key[')) add(entry.value);
    }
    return out.toSet().toList();
  }

  /// Number of uploaded files under `key` (`file` placeholders).
  static int _fileCount(Map<String, dynamic> body, String key) {
    var count = 0;
    for (final entry in body.entries) {
      if (entry.key == key || entry.key.startsWith('$key[')) {
        final v = entry.value;
        if (v is List) {
          count += v.where((e) => e != null && '$e'.isNotEmpty).length;
        } else if (v != null && '$v'.isNotEmpty) {
          count += 1;
        }
      }
    }
    return count;
  }

  static List<String> _strings(Map<String, dynamic> body, String key) {
    final out = <String>[];
    void add(dynamic v) {
      if (v == null) return;
      if (v is List) {
        v.forEach(add);
        return;
      }
      final s = v.toString().trim();
      if (s.isEmpty) return;
      if (s.startsWith('[')) {
        try {
          add(jsonDecode(s));
          return;
        } catch (_) {}
      }
      out.addAll(s.split(',').map((e) => e.trim()).where((e) => e.isNotEmpty));
    }

    for (final entry in body.entries) {
      if (entry.key == key || entry.key.startsWith('$key[')) add(entry.value);
    }
    return out;
  }

  DateTime? _nextByFrequency(DateTime from, String? frequency) {
    switch (frequency) {
      case 'daily':
        return from.add(const Duration(days: 1));
      case 'bidaily':
        return from.add(const Duration(days: 2));
      case 'weekly':
        return from.add(const Duration(days: 7));
      case 'biweekly':
        return from.add(const Duration(days: 14));
      case 'monthly':
        return DateTime(from.year, from.month + 1, from.day);
      case 'bimonthly':
        return DateTime(from.year, from.month + 2, from.day);
      case 'half_year':
        return DateTime(from.year, from.month + 6, from.day);
      case 'yearly':
        return DateTime(from.year + 1, from.month, from.day);
    }
    return null;
  }

  ///endregion Value helpers

  ///region Seed

  void _seed() {
    final now = DateTime.now();
    _today = DateTime(now.year, now.month, now.day);
    _seq = 1000;
    _password = null;
    _birds.clear();
    _breedings.clear();
    _boxLimits
      ..clear()
      ..addAll({2024: 10, 2025: 12, 2026: 16});
    _vaccines.clear();
    _diseases.clear();
    _preventions.clear();
    _tasks.clear();
    _ancestors.clear();
    _achievements.clear();
    _messages.clear();

    _user = {
      'id': 1,
      'name': 'مربي تجريبي',
      'email': 'demo@birdmatch.app',
      'role': 'user',
      'image': null,
      'created_at': '2025-06-01T10:00:00.000000Z',
      'updated_at': mockIso(_today),
    };

    _seedBirds();
    _seedBreeding();
    _seedHealth();
    _seedDosageTasks();
    _seedPedigreeExtras();
  }

  void _addBird({
    required int id,
    String? ring,
    String? sex,
    int? year,
    required int color,
    int? modifier,
    String status = 'Healthy',
    int? sire,
    int? dam,
    String? remarks,
    List<int> markings = const [],
    List<int> patterns = const [],
    int? cage,
    bool foster = false,
    List<String>? eggDates,
    String? maleRing,
    String? henRing,
    int? photo,
    String? created,
  }) {
    final createdAt = created ?? '${year ?? 2025}-0${(id % 8) + 1}-1${id % 9}T10:${10 + id % 40}:00.000000Z';
    _birds[id] = {
      'id': id,
      'bird_id': 'BIRD-${(0x68A1C3 + id * 7919).toRadixString(16).toUpperCase()}',
      'sire_id': sire,
      'dam_id': dam,
      'color_id': color,
      'color_modifier_id': modifier,
      'hatch_year': year,
      'ring_number': ring,
      'sex': sex,
      'status': status,
      'remarks': remarks,
      'is_foster': foster,
      'egg_dates': eggDates,
      'cage_number': cage,
      'male_ring_number': maleRing,
      'hen_ring_number': henRing,
      'created_at': createdAt,
      'updated_at': createdAt,
      'marking_ids': markings,
      'pattern_ids': patterns,
      'images': photo == null
          ? <Map<String, dynamic>>[]
          : [
              {
                'id': id * 10 + 1,
                'path': MockSeed.birdPhotos[photo % MockSeed.birdPhotos.length],
                'is_primary': true,
              },
            ],
      'is_used': false,
    };
  }

  void _seedBirds() {
    // Generation 1 — founders (2023)
    _addBird(id: 1, ring: 'TR-23-104512', sex: 'Cock', year: 2023, color: 1, patterns: [1], markings: [1], cage: 1, photo: 0,
        remarks: 'ذكر مؤسس من سلالة بلجيكية، طيران قوي وإنتاج ممتاز');
    _addBird(id: 2, ring: 'TR-23-104518', sex: 'Hen', year: 2023, color: 1, modifier: 3, patterns: [3], cage: 2, remarks: 'أنثى هادئة وأم ممتازة');
    _addBird(id: 3, ring: 'TR-23-104530', sex: 'Cock', year: 2023, color: 2, patterns: [1], markings: [3], cage: 3, photo: 1, remarks: 'أحمر رمادي نادر، عيون برتقالية');
    _addBird(id: 4, ring: 'TR-23-104533', sex: 'Hen', year: 2023, color: 2, modifier: 1, patterns: [3], markings: [4], cage: 4, remarks: 'غريزل بخطوط واضحة');
    _addBird(id: 5, ring: 'TR-23-104547', sex: 'Cock', year: 2023, color: 4, modifier: 2, markings: [6], cage: 5, remarks: 'أسود منتشر لامع');
    _addBird(id: 6, ring: 'TR-23-104551', sex: 'Hen', year: 2023, color: 9, markings: [2], cage: 6, photo: 2, remarks: 'أبيض نقي');
    _addBird(id: 7, ring: 'TR-23-104566', sex: 'Cock', year: 2023, color: 5, modifier: 8, patterns: [4], cage: 7, status: 'Sold', remarks: 'بيع لمربٍّ في إسطنبول');
    _addBird(id: 8, ring: 'TR-23-104570', sex: 'Hen', year: 2023, color: 6, patterns: [2], cage: 8, status: 'Dead', remarks: 'نفقت في شتاء 2025');

    // Generation 2 (2024)
    _addBird(id: 9, ring: 'TR-24-208811', sex: 'Cock', year: 2024, color: 1, patterns: [1], markings: [1], sire: 1, dam: 2, cage: 9, photo: 3,
        remarks: 'أفضل ذكر في الغية، ابن الزوج المؤسس');
    _addBird(id: 10, ring: 'TR-24-208815', sex: 'Hen', year: 2024, color: 2, modifier: 1, patterns: [3], sire: 3, dam: 4, cage: 10, remarks: 'خصوبة عالية');
    _addBird(id: 11, ring: 'TR-24-208823', sex: 'Cock', year: 2024, color: 4, modifier: 2, markings: [6], sire: 5, dam: 6, cage: 11, remarks: 'بنية قوية وصدر عريض');
    _addBird(id: 12, ring: 'TR-24-208830', sex: 'Hen', year: 2024, color: 5, patterns: [4], markings: [4], sire: 7, dam: 8, cage: 12, status: 'Sick',
        remarks: 'تحت العلاج من الكوكسيديا');

    // Generation 3 (2025)
    _addBird(id: 13, ring: 'TR-25-311402', sex: 'Cock', year: 2025, color: 1, modifier: 1, patterns: [1], markings: [1, 3], sire: 9, dam: 10, cage: 13, photo: 4,
        remarks: 'غريزل أزرق، واعد جداً');
    _addBird(id: 14, ring: 'TR-25-311405', sex: 'Hen', year: 2025, color: 2, patterns: [3], sire: 9, dam: 10, cage: 14, remarks: 'أخت ‎TR-25-311402‎ من نفس العش');
    _addBird(id: 15, ring: 'TR-25-311417', sex: 'Cock', year: 2025, color: 3, patterns: [1], sire: 11, dam: 12, cage: 15, remarks: 'بني نادر');
    _addBird(id: 16, ring: 'TR-25-311420', sex: 'Hen', year: 2025, color: 4, modifier: 2, markings: [8], sire: 11, dam: 12, cage: 16, photo: 5,
        remarks: 'سوداء لامعة بصدرية بيضاء');
    _addBird(id: 17, ring: 'TR-25-311436', sex: 'Hen', year: 2025, color: 11, patterns: [2], sire: 9, dam: 12, cage: 17, status: 'Sick',
        remarks: 'صوت خرخرة — تحت المراقبة');

    // Generation 4 (2026)
    _addBird(id: 18, ring: 'TR-26-402201', sex: 'Cock', year: 2026, color: 1, modifier: 1, patterns: [3], markings: [1], sire: 13, dam: 16, cage: 18, photo: 0,
        remarks: 'أول إنتاج 2026');
    _addBird(id: 19, ring: 'TR-26-402207', sex: 'Hen', year: 2026, color: 3, patterns: [1], sire: 15, dam: 14, cage: 19, remarks: 'نشيطة جداً');
    _addBird(id: 20, ring: 'TR-26-402212', sex: 'Cock', year: 2026, color: 4, modifier: 6, markings: [5], sire: 13, dam: 16, cage: 20, remarks: 'إنديغو مميز');
    _addBird(id: 21, ring: 'TR-26-402219', sex: 'Hen', year: 2026, color: 10, patterns: [2], markings: [7], sire: 15, dam: 14, cage: 21, photo: 2,
        remarks: 'فضية بذيل أبيض');

    // Foster pairs
    _addBird(
      id: 22,
      color: 9,
      foster: true,
      cage: 31,
      maleRing: 'TR-22-090011',
      henRing: 'TR-22-090014',
      eggDates: [mockYmd(_day(-3)), mockYmd(_day(-41))],
      remarks: 'زوج حاضن هادئ وموثوق',
      created: '2025-02-10T09:00:00.000000Z',
    );
    _addBird(
      id: 23,
      color: 11,
      foster: true,
      cage: 32,
      maleRing: 'TR-22-090027',
      henRing: 'TR-22-090031',
      eggDates: [mockYmd(_day(-17)), mockYmd(_day(-60))],
      remarks: 'يربي الصغار بشكل ممتاز',
      created: '2025-02-10T09:05:00.000000Z',
    );
    _addBird(
      id: 24,
      color: 4,
      status: 'Healthy',
      foster: true,
      cage: 33,
      maleRing: 'TR-23-095102',
      henRing: 'TR-23-095108',
      remarks: 'زوج حاضن جديد لم يبض بعد',
      created: '2026-01-15T09:00:00.000000Z',
    );
  }

  void _addBreeding({
    required int id,
    required int season,
    required String box,
    required int cock,
    required int hen,
    required DateTime mating,
    required String status,
    int? y1,
    int? y2,
    int? firstFoster,
    int? secondFoster,
    bool eggs = true,
    String? notes,
    String? health,
    String? behavior,
    String? compatibility,
  }) {
    final firstEgg = eggs ? mating.add(const Duration(days: 8)) : null;
    final secondEgg = eggs ? mating.add(const Duration(days: 10)) : null;
    _breedings[id] = {
      'id': id,
      'season': season,
      'pair_id': 'PAIR-${(0x68B19E + id * 104729).toRadixString(16).toUpperCase()}',
      'box': box,
      'cock': cock,
      'hen': hen,
      'mating': mating,
      'first_egg': firstEgg,
      'second_egg': secondEgg,
      'first_hatch': firstEgg?.add(const Duration(days: 18)),
      'second_hatch': firstEgg?.add(const Duration(days: 20)),
      'first_foster': firstFoster,
      'second_foster': secondFoster,
      'y1': y1,
      'y2': y2,
      'status': status,
      'health': health,
      'behavior': behavior,
      'compatibility': compatibility,
      'notes': notes,
      'created_at': mockIso(mating.subtract(const Duration(days: 1))),
      'updated_at': mockIso(mating.add(const Duration(days: 30))),
    };
  }

  void _seedBreeding() {
    // Season 2025
    _addBreeding(id: 1, season: 2025, box: '1', cock: 9, hen: 10, mating: DateTime(2025, 3, 2), status: 'successful', y1: 13, y2: 14,
        notes: 'زوج ممتاز، فقس البيضتان', compatibility: 'تفاهم سريع منذ اليوم الأول');
    _addBreeding(id: 2, season: 2025, box: '2', cock: 11, hen: 12, mating: DateTime(2025, 3, 5), status: 'successful', y1: 15, y2: 16, firstFoster: 22,
        notes: 'نُقلت البيضة الأولى إلى الحاضن 31', behavior: 'الذكر عدواني قليلاً في البداية');
    _addBreeding(id: 3, season: 2025, box: '3', cock: 9, hen: 12, mating: DateTime(2025, 4, 12), status: 'successful', y1: 17,
        health: 'البيضة الثانية غير مخصبة');
    _addBreeding(id: 4, season: 2025, box: '4', cock: 1, hen: 2, mating: DateTime(2025, 3, 20), status: 'fertility_problems',
        notes: 'لا إخصاب للمرة الثانية — راحة للزوج المؤسس');

    // Season 2026
    _addBreeding(id: 5, season: 2026, box: '1', cock: 13, hen: 16, mating: DateTime(2026, 3, 1), status: 'successful', y1: 18, y2: 20,
        notes: 'أفضل زوج لهذا الموسم');
    _addBreeding(id: 6, season: 2026, box: '2', cock: 15, hen: 14, mating: DateTime(2026, 3, 4), status: 'successful', y1: 19, y2: 21, secondFoster: 23,
        notes: 'البيضة الثانية عند الحاضن 32');
    _addBreeding(id: 7, season: 2026, box: '3', cock: 11, hen: 17, mating: DateTime(2026, 4, 10), status: 'hen_not_laying', eggs: false,
        health: 'الأنثى مريضة — فُصل الزوج');
    _addBreeding(id: 8, season: 2026, box: '4', cock: 9, hen: 6, mating: _day(-12), status: 'in_progress', firstFoster: 22,
        notes: 'زوج متأخر — البيض تحت الحاضن 31', compatibility: 'جيد');

    // Second egg of the late pair has not been laid yet.
    _breedings[8]!['second_egg'] = null;
    _breedings[8]!['second_hatch'] = null;
    _birds[22]!['is_used'] = true;
  }

  Map<String, dynamic> _vaccineRec(int id, int bird, int type, int adminOffset, int? nextOffset, String? freq, int? endOffset, String? notes) => {
        'id': id,
        'bird_id': bird,
        'type_id': type,
        'date': _day(adminOffset),
        'next': nextOffset == null ? null : _day(nextOffset),
        'frequency': freq,
        'end': endOffset == null ? null : _day(endOffset),
        'notes': notes,
        'created_at': mockIso(_day(adminOffset)),
        'updated_at': mockIso(_day(adminOffset)),
      };

  void _seedHealth() {
    for (final r in [
      _vaccineRec(1, 13, 1, -177, 5, 'half_year', null, 'جرعة معززة كل ستة أشهر'),
      _vaccineRec(2, 14, 1, -177, 5, 'half_year', null, 'جرعة معززة كل ستة أشهر'),
      _vaccineRec(3, 18, 1, -40, 142, 'half_year', null, 'أول تحصين بعد الفطام'),
      _vaccineRec(4, 19, 1, -40, 142, 'half_year', null, 'أول تحصين بعد الفطام'),
      _vaccineRec(5, 9, 3, -30, 335, 'yearly', null, null),
      _vaccineRec(6, 10, 3, -30, 335, 'yearly', null, null),
      _vaccineRec(7, 16, 2, -12, 2, 'biweekly', 60, 'في الجناح الأيمن'),
      _vaccineRec(8, 20, 4, -20, 10, 'monthly', 100, null),
      _vaccineRec(9, 11, 5, -365, null, null, null, 'جرعة واحدة'),
    ]) {
      _vaccines[r['id'] as int] = r;
    }

    Map<String, dynamic> prev(int id, int bird, int type, int admin, int? next, String dosage, String? freq, int? end, String? notes) => {
          'id': id,
          'bird_id': bird,
          'type_id': type,
          'date': _day(admin),
          'next': next == null ? null : _day(next),
          'dosage': dosage,
          'frequency': freq,
          'end': end == null ? null : _day(end),
          'notes': notes,
          'created_at': mockIso(_day(admin)),
          'updated_at': mockIso(_day(admin)),
        };

    for (final r in [
      prev(1, 13, 1, -6, 1, '5 مل لكل لتر ماء', 'weekly', 30, 'بعد كل طيران تدريبي'),
      prev(2, 14, 1, -6, 1, '5 مل لكل لتر ماء', 'weekly', 30, null),
      prev(3, 18, 2, -55, 5, 'قرص واحد', 'bimonthly', null, 'قبل الوزن وبعده'),
      prev(4, 19, 3, -25, 5, 'كبسولة واحدة', 'monthly', 90, null),
      prev(5, 12, 4, -2, 0, 'ملعقة صغيرة على الحب', 'daily', 5, 'بعد كورس المضاد الحيوي'),
      prev(6, 21, 5, -10, 4, 'رشة خفيفة تحت الجناحين', 'biweekly', null, null),
      prev(7, 9, 6, -30, 0, 'محلول 2%', 'monthly', null, 'تعقيم كامل للغية'),
    ]) {
      _preventions[r['id'] as int] = r;
    }

    Map<String, dynamic> dis(int id, int bird, int type, int diagnosed, String symptoms, String treatment, String? dosage, String? freq, int? end, int checkup,
            String? notes) =>
        {
          'id': id,
          'bird_id': bird,
          'type_id': type,
          'date': _day(diagnosed),
          'symptoms': symptoms,
          'treatment': treatment,
          'dosage': dosage,
          'frequency': freq,
          'end': end == null ? null : _day(end),
          'checkup': _day(checkup),
          'notes': notes,
          'created_at': mockIso(_day(diagnosed)),
          'updated_at': mockIso(_day(diagnosed)),
        };

    for (final r in [
      dis(1, 12, 2, -5, 'إسهال أخضر وخمول وانتفاش الريش', 'تولترازوريل في ماء الشرب لمدة يومين ثم تكرار بعد أسبوع', '1 مل لكل لتر', 'daily', 2, 3, 'عزل الطائر عن البقية'),
      dis(2, 17, 4, -9, 'إفرازات من العين اليسرى وخرخرة', 'دوكسيسيكلين حسب وصفة الطبيب البيطري', 'نصف قرص', 'daily', 12, 5, null),
      dis(3, 15, 1, -40, 'بقع صفراء في الحلق', 'كورس مضاد للترايكوموناس 5 أيام', 'كبسولة واحدة', 'daily', -35, -28, 'شُفي تماماً'),
      dis(4, 10, 6, -70, 'فقدان وزن خفيف', 'طارد ديدان واسع الطيف', 'قرص واحد', null, -69, -56, null),
    ]) {
      _diseases[r['id'] as int] = r;
    }
  }

  void _addTask(int id, String kind, List<int> recordIds, int dueOffset, String status, {String? notes}) {
    final due = _day(dueOffset);
    _tasks[id] = {
      'id': id,
      'kind': kind,
      'record_ids': recordIds,
      'due': due,
      'status': status,
      'completed_at': status == 'completed' ? mockIso(due.add(const Duration(hours: 9))) : null,
      'notes': notes,
      'sub': [
        for (var i = 0; i < recordIds.length; i++) {'id': id * 100 + i + 1, 'record_id': recordIds[i], 'status': status},
      ],
      'created_at': mockIso(due.subtract(const Duration(days: 7))),
      'updated_at': mockIso(status == 'pending' ? due.subtract(const Duration(days: 7)) : due),
    };
  }

  void _seedDosageTasks() {
    _addTask(1, 'disease', [1], -4, 'completed', notes: 'شرب الطائر الجرعة كاملة');
    _addTask(2, 'disease', [1], -3, 'completed');
    _addTask(3, 'disease', [1], -2, 'skipped', notes: 'رفض الشرب — أُعطي بالقطارة لاحقاً');
    _addTask(4, 'disease', [1], 0, 'pending');
    _addTask(5, 'disease', [1], 1, 'pending');
    _addTask(6, 'disease', [1], 2, 'pending');
    _addTask(7, 'disease', [2], -1, 'pending');
    _addTask(8, 'disease', [2], 0, 'pending');
    _addTask(9, 'prevention', [1, 2], -6, 'completed');
    _addTask(10, 'prevention', [1, 2], 1, 'pending');
    _addTask(11, 'prevention', [3], 5, 'pending');
    _addTask(12, 'prevention', [4], -4, 'skipped');
    _addTask(13, 'prevention', [5], 0, 'pending');
    _addTask(14, 'vaccine', [1, 2], 5, 'pending');
    _addTask(15, 'vaccine', [7], 2, 'pending');
    _addTask(16, 'vaccine', [8], 10, 'pending');
  }

  void _seedPedigreeExtras() {
    _achievements[9] = [
      {'id': 1, 'title': 'المركز الأول — سباق 300 كم', 'year': 2025, 'rank': '1', 'notes': 'اتحاد مربي الحمام في بورصة'},
      {'id': 2, 'title': 'أفضل ذكر منتج', 'year': 2026, 'rank': null, 'notes': null},
    ];
    _achievements[1] = [
      {'id': 3, 'title': 'المركز الثالث — سباق 500 كم', 'year': 2024, 'rank': '3', 'notes': null},
    ];
  }

  ///endregion Seed

  ///region Serializers

  Map<String, dynamic>? _lookupJson(List<MockLookup> list, int? id) {
    if (id == null) return null;
    for (final l in list) {
      if (l.id == id) return l.toJson();
    }
    return null;
  }

  Map<String, dynamic> _imageJson(int birdId, Map<String, dynamic> img, int index) => {
        'id': img['id'],
        'bird_id': '$birdId',
        'image_path': img['path'],
        'is_primary': img['is_primary'] == true,
        'display_order': '${index + 1}',
        'created_at': '2025-08-01T10:00:00.000000Z',
        'updated_at': '2025-08-01T10:00:00.000000Z',
      };

  /// Full bird payload as `Bird.fromJson` expects it.
  Map<String, dynamic> _birdJson(Map<String, dynamic> b, {int depth = 1, bool withImages = true, bool withFoster = false}) {
    final id = b['id'] as int;
    final rawImages = withBirdImages ? (b['images'] as List).cast<Map<String, dynamic>>() : const <Map<String, dynamic>>[];
    final images = [for (var i = 0; i < rawImages.length; i++) _imageJson(id, rawImages[i], i)];
    Map<String, dynamic>? primary;
    for (final img in images) {
      if (img['is_primary'] == true) primary = img;
    }
    primary ??= images.isEmpty ? null : images.first;

    final sire = _birds[b['sire_id']];
    final dam = _birds[b['dam_id']];

    final pivotDate = b['created_at'];
    return {
      'id': id,
      'bird_id': b['bird_id'],
      'user_id': '1',
      'sire_id': sire == null ? null : b['sire_id'],
      'dam_id': dam == null ? null : b['dam_id'],
      'color_id': b['color_id'],
      'color_modifier_id': b['color_modifier_id'],
      'hatch_year': b['hatch_year'],
      'ring_number': b['ring_number'],
      'sex': b['sex'],
      'status': b['status'],
      'remarks': b['remarks'],
      'is_foster': b['is_foster'] == true,
      'egg_dates': b['egg_dates'],
      'cage_number': b['cage_number'],
      'male_ring_number': b['male_ring_number'],
      'hen_ring_number': b['hen_ring_number'],
      'created_at': b['created_at'],
      'updated_at': b['updated_at'],
      'deleted_at': null,
      'markings': [
        for (final mid in (b['marking_ids'] as List).cast<int>())
          if (_lookupJson(MockSeed.markings, mid) != null)
            {
              ..._lookupJson(MockSeed.markings, mid)!,
              'pivot': {'bird_id': '$id', 'marking_id': '$mid', 'created_at': pivotDate, 'updated_at': pivotDate},
            },
      ],
      'patterns': [
        for (final pid in (b['pattern_ids'] as List).cast<int>())
          if (_lookupJson(MockSeed.patterns, pid) != null)
            {
              ..._lookupJson(MockSeed.patterns, pid)!,
              'pivot': {'bird_id': '$id', 'pattern_id': '$pid'},
            },
      ],
      'primary_image': primary,
      'color': _lookupJson(MockSeed.colors, b['color_id'] as int?),
      'color_modifier': _lookupJson(MockSeed.colorModifiers, b['color_modifier_id'] as int?),
      if (withImages) 'images': images,
      'sire': depth > 0 && sire != null ? _birdJson(sire, depth: depth - 1, withImages: false) : null,
      'dam': depth > 0 && dam != null ? _birdJson(dam, depth: depth - 1, withImages: false) : null,
      if (withFoster && b['is_foster'] == true) 'foster_history': _fosterHistory(id),
      if (withFoster && b['is_foster'] == true) 'foster_youngsters': _fosterYoungsters(id),
    };
  }

  Map<String, dynamic>? _birdShort(int? id, {bool withParents = false}) {
    final b = _birds[id];
    if (b == null) return null;
    return _birdJson(b, depth: withParents ? 1 : 0, withImages: false);
  }

  Map<String, dynamic>? _parentInfo(int? id) {
    final b = _birds[id];
    if (b == null) return null;
    return {'id': id, 'ring_number': b['ring_number']};
  }

  List<Map<String, dynamic>> _fosterHistory(int fosterId) {
    final out = <Map<String, dynamic>>[];
    for (final r in _sortedBreedings()) {
      for (final slot in const ['first', 'second']) {
        if (r['${slot}_foster'] == fosterId) {
          out.add({
            'id': r['id'],
            'breeding_season': r['season'],
            'cock_bird': _parentInfo(r['cock'] as int?),
            'hen_bird': _parentInfo(r['hen'] as int?),
            'egg_type': slot,
            'egg_date': r['${slot}_egg'] == null ? null : mockYmd(r['${slot}_egg'] as DateTime),
            'hatch_date': r['${slot}_hatch'] == null ? null : mockYmd(r['${slot}_hatch'] as DateTime),
            'pair_status': r['status'],
          });
        }
      }
    }
    return out;
  }

  List<Map<String, dynamic>> _fosterYoungsters(int fosterId) {
    final out = <Map<String, dynamic>>[];
    for (final r in _sortedBreedings()) {
      for (final slot in const ['first', 'second']) {
        final youngsterKey = slot == 'first' ? 'y1' : 'y2';
        if (r['${slot}_foster'] == fosterId && r[youngsterKey] != null && _birds[r[youngsterKey]] != null) {
          out.add({
            'chick': slot == 'first' ? 'youngster1' : 'youngster2',
            'youngster': _birdShort(r[youngsterKey] as int?),
            'breeding_record': {
              'id': r['id'],
              'breeding_season': r['season'],
              'cock_bird': _parentInfo(r['cock'] as int?),
              'hen_bird': _parentInfo(r['hen'] as int?),
            },
            'egg_type': slot,
            'hatch_date': r['${slot}_hatch'] == null ? null : mockYmd(r['${slot}_hatch'] as DateTime),
            'egg_date': r['${slot}_egg'] == null ? null : mockYmd(r['${slot}_egg'] as DateTime),
          });
        }
      }
    }
    return out;
  }

  ///endregion Serializers

  ///region Auth & account

  Map<String, dynamic> _userJson() => {
        ..._user,
        'admin': _user['role'],
        'marking_id': null,
        'marking': null,
      };

  Map<String, dynamic> _authPayload() => {
        'user': _userJson(),
        'accessToken': 'mock.${base64Url.encode(utf8.encode('${_user['email']}:${DateTime.now().millisecondsSinceEpoch}')).replaceAll('=', '')}',
        'token_type': 'Bearer',
      };

  MockReply _login(Map<String, dynamic> b) {
    final email = _s(b['email']);
    final password = _s(b['password']);
    if (email == null) return _fail('البريد الإلكتروني مطلوب');
    if (password == null) return _fail('كلمة المرور مطلوبة');
    if (email != _user['email']) {
      _user = {
        ..._user,
        'email': email,
        'name': _user['name'] == 'مربي تجريبي' ? email.split('@').first : _user['name'],
      };
    }
    _password = password;
    return _ok(_authPayload(), message: 'تم تسجيل الدخول بنجاح');
  }

  MockReply _register(Map<String, dynamic> b) {
    final name = _s(b['name']);
    final email = _s(b['email']);
    final password = _s(b['password']);
    final confirmation = _s(b['password_confirmation']) ?? password;
    if (name == null) return _fail('الاسم مطلوب');
    if (email == null || !email.contains('@')) return _fail('البريد الإلكتروني غير صالح');
    if (password == null || password.length < 6) return _fail('كلمة المرور يجب أن تكون 6 أحرف على الأقل');
    if (password != confirmation) return _fail('كلمتا المرور غير متطابقتين');
    _user = {
      ..._user,
      'name': name,
      'email': email,
      'created_at': mockIso(DateTime.now().toUtc()),
      'updated_at': mockIso(DateTime.now().toUtc()),
    };
    _password = password;
    return _ok(_authPayload(), message: 'تم إنشاء الحساب بنجاح');
  }

  MockReply _forgotPassword(Map<String, dynamic> b) {
    final email = _s(b['email']);
    if (email == null) return _fail('البريد الإلكتروني مطلوب');
    // The app parses this response as AuthDto (user + accessToken) and logs
    // the user in, so the payload must have that shape.
    return _ok(_authPayload(), message: 'تم إرسال رابط إعادة تعيين كلمة المرور إلى $email');
  }

  MockReply _updateProfile(Map<String, dynamic> b) {
    final name = _s(b['name']);
    if (b.containsKey('name') && name == null) return _fail('الاسم مطلوب');
    _user = {
      ..._user,
      if (name != null) 'name': name,
      if (_s(b['email']) != null) 'email': _s(b['email']),
      if (b.containsKey('image')) 'image': null,
      'updated_at': mockIso(DateTime.now().toUtc()),
    };
    return _ok(_userJson(), message: 'تم تحديث الملف الشخصي');
  }

  MockReply _changePassword(Map<String, dynamic> b) {
    final current = _s(b['current_password']);
    final next = _s(b['new_password']) ?? _s(b['password']);
    final confirmation = _s(b['new_password_confirmation']) ?? _s(b['password_confirmation']) ?? next;
    if (current == null) return _fail('كلمة المرور الحالية مطلوبة');
    if (_password != null && current != _password) return _fail('كلمة المرور الحالية غير صحيحة');
    if (next == null || next.length < 6) return _fail('كلمة المرور الجديدة يجب أن تكون 6 أحرف على الأقل');
    if (next != confirmation) return _fail('كلمتا المرور غير متطابقتين');
    _password = next;
    return _ok(_userJson(), message: 'تم تغيير كلمة المرور بنجاح');
  }

  MockReply _sendMessage(Map<String, dynamic> b) {
    final message = _s(b['message']);
    if (message == null) return _fail('الرسالة مطلوبة');
    _messages.add({'message': message, 'at': DateTime.now().toIso8601String()});
    return _ok(null, message: 'تم إرسال رسالتك، سنرد عليك قريباً');
  }

  ///endregion Auth & account

  ///region Birds

  MockReply? _routeBirds(String m, List<String> s, Map<String, String> q, Map<String, dynamic> b) {
    final path = s.join('/');
    switch (path) {
      case 'birds/get':
        return _birdGet(_i(q['id']));
      case 'birds/getAll':
        return _birdsGetAll(q);
      case 'birds/upsert':
        return _birdUpsert(b, q);
      case 'birds/delete':
        return _birdDelete(_i(q['id']) ?? _i(b['id']));
      case 'birds/colors/getAll':
        return _ok([for (final c in MockSeed.colors) c.toJson(withDates: false)]);
      case 'birds/color-modifiers/getAll':
        return _ok([for (final c in MockSeed.colorModifiers) c.toJson(withDates: false)]);
      case 'birds/markings/getAll':
        return _ok([for (final c in MockSeed.markings) c.toJson()]);
      case 'birds/patterns/getAll':
        return _ok([for (final c in MockSeed.patterns) c.toJson()]);
      case 'birds/parents/getAll':
        final alive = _activeBirds().where((e) => e['status'] != 'Dead' && e['status'] != 'Sold');
        return _ok({
          'cocks': [for (final e in alive.where((e) => e['sex'] == 'Cock')) _birdJson(e, depth: 0, withImages: false)],
          'hens': [for (final e in alive.where((e) => e['sex'] == 'Hen')) _birdJson(e, depth: 0, withImages: false)],
        });
    }
    // birds/{id}/images/{imageId}
    if (s.length == 4 && s[2] == 'images') {
      final bird = _birds[_i(s[1])];
      if (bird == null) return _notFound('الطائر غير موجود');
      (bird['images'] as List).removeWhere((e) => e['id'] == _i(s[3]));
      return _ok(null, message: 'تم حذف الصورة');
    }
    return null;
  }

  Iterable<Map<String, dynamic>> _activeBirds() => _birds.values.where((e) => e['is_foster'] != true);

  List<Map<String, dynamic>> _filterBirds(Map<String, String> q, {String searchKey = 'search'}) {
    final search = _s(q[searchKey])?.toLowerCase();
    final sex = _s(q['sex'])?.toLowerCase();
    final status = _s(q['status'])?.toLowerCase();
    final colorId = _i(q['color_id']);
    final year = _i(q['year']);
    final foster = _s(q['foster']) ?? _s(q['is_foster']);

    final list = _birds.values.where((e) {
      if (foster != null && (e['is_foster'] == true) != _flag(foster)) return false;
      if (sex != null && '${e['sex']}'.toLowerCase() != sex) return false;
      if (status != null && '${e['status']}'.toLowerCase() != status) return false;
      if (colorId != null && e['color_id'] != colorId) return false;
      if (year != null && e['hatch_year'] != year) return false;
      if (search != null) {
        final haystack = [
          e['ring_number'],
          e['bird_id'],
          e['remarks'],
          e['male_ring_number'],
          e['hen_ring_number'],
          e['cage_number'],
        ].whereType<Object>().join(' ').toLowerCase();
        if (!haystack.contains(search)) return false;
      }
      return true;
    }).toList();

    // Newest first, like the real API.
    list.sort((a, b) {
      final ya = (a['hatch_year'] as int?) ?? 0;
      final yb = (b['hatch_year'] as int?) ?? 0;
      if (ya != yb) return yb.compareTo(ya);
      return (b['id'] as int).compareTo(a['id'] as int);
    });
    return list;
  }

  MockReply _birdsGetAll(Map<String, String> q) {
    final list = _filterBirds(q);
    final pageParam = _i(q['page']);
    // birds_sheet calls without `page`: give it everything in one page.
    final size = pageParam == null ? math.max(1, list.length) : (_i(q['per_page']) ?? birdsPageSize);
    final page = math.max(1, pageParam ?? 1);
    return _ok(
      [for (final e in _slice(list, page, size)) _birdJson(e, withImages: false, withFoster: true)],
      paging: _paging(list.length, page, size),
    );
  }

  MockReply _birdGet(int? id) {
    final bird = _birds[id];
    if (bird == null) return _notFound('الطائر غير موجود');
    return _ok(_birdJson(bird, withFoster: true));
  }

  MockReply _birdUpsert(Map<String, dynamic> b, Map<String, String> q) {
    final id = _i(b['id']);
    final existing = id == null ? null : _birds[id];
    if (id != null && existing == null) return _notFound('الطائر غير موجود');

    final isFoster = b.containsKey('is_foster') ? _flag(b['is_foster']) : (_s(q['is_foster']) != null ? _flag(q['is_foster']) : existing?['is_foster'] == true);
    final ring = _s(b['ring_number']);

    if (!isFoster) {
      if (ring == null && existing?['ring_number'] == null) return _fail('رقم الحلقة مطلوب');
      if (ring != null) {
        final duplicate = _activeBirds().any((e) => e['id'] != id && '${e['ring_number']}'.toLowerCase() == ring.toLowerCase());
        if (duplicate) return _fail('رقم الحلقة $ring مستخدم لطائر آخر');
      }
      final sex = _s(b['sex']);
      if (sex == null && existing?['sex'] == null) return _fail('الجنس مطلوب');
    } else {
      if (_i(b['cage_number']) == null && existing?['cage_number'] == null) return _fail('رقم القفص مطلوب');
    }

    final newId = existing == null ? _nextBirdId() : id!;
    final nowIso = mockIso(DateTime.now().toUtc());
    final bird = existing ??
        <String, dynamic>{
          'id': newId,
          'bird_id': 'BIRD-${(0x68A1C3 + newId * 7919).toRadixString(16).toUpperCase()}',
          'sire_id': null,
          'dam_id': null,
          'color_id': 1,
          'color_modifier_id': null,
          'hatch_year': isFoster ? null : _today.year,
          'ring_number': null,
          'sex': null,
          'status': 'Healthy',
          'remarks': null,
          'is_foster': isFoster,
          'egg_dates': null,
          'cage_number': null,
          'male_ring_number': null,
          'hen_ring_number': null,
          'created_at': nowIso,
          'updated_at': nowIso,
          'marking_ids': <int>[],
          'pattern_ids': <int>[],
          'images': <Map<String, dynamic>>[],
          'is_used': false,
        };

    void setIfPresent(String key, dynamic Function(dynamic) parse) {
      if (b.containsKey(key)) bird[key] = parse(b[key]);
    }

    bird['is_foster'] = isFoster;
    setIfPresent('color_id', (v) => _i(v) ?? bird['color_id'] ?? 1);
    setIfPresent('status', (v) => _s(v) ?? 'Healthy');
    setIfPresent('remarks', _s);
    setIfPresent('cage_number', _i);

    if (isFoster) {
      setIfPresent('male_ring_number', _s);
      setIfPresent('hen_ring_number', _s);
    } else {
      setIfPresent('ring_number', _s);
      setIfPresent('sex', (v) => _s(v) ?? bird['sex']);
      setIfPresent('hatch_year', (v) => _i(v) ?? bird['hatch_year'] ?? _today.year);
      setIfPresent('color_modifier_id', _i);
      setIfPresent('sire_id', (v) {
        final sireId = _i(v);
        return sireId == newId ? null : sireId;
      });
      setIfPresent('dam_id', (v) {
        final damId = _i(v);
        return damId == newId ? null : damId;
      });
      bird['marking_ids'] = _ids(b, 'markings').where((e) => MockSeed.markings.any((l) => l.id == e)).toList();
      bird['pattern_ids'] = _ids(b, 'patterns').where((e) => MockSeed.patterns.any((l) => l.id == e)).toList();

      // Images: removals, new uploads (placeholder photos) and primary index.
      final images = (bird['images'] as List).cast<Map<String, dynamic>>();
      final removed = _ids(b, 'remove_images');
      images.removeWhere((e) => removed.contains(e['id']));
      final uploads = _fileCount(b, 'images');
      for (var i = 0; i < uploads; i++) {
        images.add({
          'id': _id(),
          'path': MockSeed.birdPhotos[(newId + images.length) % MockSeed.birdPhotos.length],
          'is_primary': false,
        });
      }
      final primaryIndex = _i(b['primary_image']);
      if (images.isNotEmpty) {
        final index = primaryIndex == null ? images.indexWhere((e) => e['is_primary'] == true) : primaryIndex - 1;
        final safeIndex = index < 0 || index >= images.length ? 0 : index;
        for (var i = 0; i < images.length; i++) {
          images[i]['is_primary'] = i == safeIndex;
        }
      }
    }

    bird['updated_at'] = nowIso;
    _birds[newId] = bird;

    return _ok(
      _birdJson(bird, withFoster: true),
      message: existing == null ? 'تمت إضافة الطائر بنجاح' : 'تم تحديث بيانات الطائر',
    );
  }

  int _nextBirdId() => (_birds.keys.isEmpty ? 0 : _birds.keys.reduce(math.max)) + 1;

  MockReply _birdDelete(int? id) {
    if (id == null || !_birds.containsKey(id)) return _notFound('الطائر غير موجود');
    _birds.remove(id);
    for (final bird in _birds.values) {
      if (bird['sire_id'] == id) bird['sire_id'] = null;
      if (bird['dam_id'] == id) bird['dam_id'] = null;
    }
    for (final r in _breedings.values) {
      for (final key in const ['first_foster', 'second_foster', 'y1', 'y2']) {
        if (r[key] == id) r[key] = null;
      }
    }
    // Health records of a deleted bird go with it (the dashboard parser
    // requires a non-null bird on every upcoming/active record).
    _vaccines.removeWhere((_, r) => r['bird_id'] == id);
    _preventions.removeWhere((_, r) => r['bird_id'] == id);
    _diseases.removeWhere((_, r) => r['bird_id'] == id);
    _cleanupTasks();
    _ancestors.remove(id);
    _achievements.remove(id);
    return _ok(null, message: 'تم حذف الطائر');
  }

  ///endregion Birds

  ///region Pedigree

  MockReply? _routePedigree(String m, List<String> s, Map<String, String> q, Map<String, dynamic> b) {
    final n = s.length;
    if (n == 2 && s[1] == 'getAll') return _pedigreeGetAll(q);
    if (n == 2 && s[1] == 'graphviz-status') return _ok({'available': false, 'version': null});
    final birdId = n >= 2 ? _i(s[1]) : null;
    if (birdId == null) return null;
    final bird = _birds[birdId];
    if (bird == null) return _notFound('الطائر غير موجود');

    if (n == 2) {
      return _ok({
        'bird': _birdJson(bird),
        'ancestors': _ancestors[birdId] ?? [],
        'achievements': _achievements[birdId] ?? [],
        'tree': _pedigreeNode(bird, 0, 3),
      });
    }
    switch (s[2]) {
      case 'data':
        final generations = (_i(q['generations']) ?? 3).clamp(1, 6);
        return _ok({
          'data': _pedigreeNode(bird, 0, generations),
          'bird': {'id': birdId, 'ring_number': bird['ring_number'] ?? '', 'hatch_year': bird['hatch_year'] ?? 0},
          'generations': generations,
        });
      case 'html':
        return _ok({'html': _pedigreeHtml(bird)});
      case 'chart':
        return _ok({'base64': null, 'format': q['format'] ?? 'png', 'message': 'Charts are not available in the mock backend'});
      case 'upsert':
        if (b.containsKey('sire_id')) bird['sire_id'] = _i(b['sire_id']) == birdId ? null : _i(b['sire_id']);
        if (b.containsKey('dam_id')) bird['dam_id'] = _i(b['dam_id']) == birdId ? null : _i(b['dam_id']);
        return _ok(_birdJson(bird), message: 'تم تحديث النسب');
      case 'addAncestor':
        final list = _ancestors.putIfAbsent(birdId, () => []);
        final ancestor = {
          'id': _id(),
          'position': _s(b['position']) ?? 'sire',
          'ring_number': _s(b['ring_number']),
          'name': _s(b['name']),
          'color': _s(b['color']),
          'notes': _s(b['notes']),
        };
        list.add(ancestor);
        return _ok(ancestor, message: 'تمت إضافة السلف');
      case 'ancestors':
        if (n < 4) return null;
        return _mutateChild(_ancestors[birdId], _i(s[3]), m, b, const ['position', 'ring_number', 'name', 'color', 'notes']);
      case 'addAchievement':
        final list = _achievements.putIfAbsent(birdId, () => []);
        final achievement = {
          'id': _id(),
          'title': _s(b['title']) ?? 'إنجاز',
          'year': _i(b['year']) ?? _today.year,
          'rank': _s(b['rank']),
          'notes': _s(b['notes']),
        };
        list.add(achievement);
        return _ok(achievement, message: 'تمت إضافة الإنجاز');
      case 'achievements':
        if (n < 4) return null;
        return _mutateChild(_achievements[birdId], _i(s[3]), m, b, const ['title', 'year', 'rank', 'notes']);
    }
    return null;
  }

  MockReply _mutateChild(List<Map<String, dynamic>>? list, int? childId, String m, Map<String, dynamic> b, List<String> keys) {
    final index = list?.indexWhere((e) => e['id'] == childId) ?? -1;
    if (list == null || index < 0) return _notFound('العنصر غير موجود');
    if (m == 'DELETE') {
      list.removeAt(index);
      return _ok(null, message: 'تم الحذف');
    }
    for (final key in keys) {
      if (b.containsKey(key)) list[index][key] = key == 'year' ? _i(b[key]) : _s(b[key]);
    }
    return _ok(list[index], message: 'تم التحديث');
  }

  Map<String, dynamic> _pedigreeNode(Map<String, dynamic> b, int generation, int maxGeneration) {
    final images = withBirdImages ? (b['images'] as List).cast<Map<String, dynamic>>() : const <Map<String, dynamic>>[];
    final sire = _birds[b['sire_id']];
    final dam = _birds[b['dam_id']];
    return {
      'id': b['id'],
      'ring_number': b['ring_number'] ?? '',
      'sex': b['sex'] ?? '',
      'hatch_year': b['hatch_year'] ?? 0,
      'color': _lookupJson(MockSeed.colors, b['color_id'] as int?),
      'color_modifier': _lookupJson(MockSeed.colorModifiers, b['color_modifier_id'] as int?),
      'status': b['status'] ?? '',
      'generation': generation,
      'cage_number': b['cage_number'],
      'image_path': images.isEmpty ? null : images.first['path'],
      'sire': generation < maxGeneration && sire != null ? _pedigreeNode(sire, generation + 1, maxGeneration) : null,
      'dam': generation < maxGeneration && dam != null ? _pedigreeNode(dam, generation + 1, maxGeneration) : null,
    };
  }

  String _pedigreeHtml(Map<String, dynamic> b) {
    String row(Map<String, dynamic>? bird, String label) =>
        '<li><strong>$label:</strong> ${bird == null ? '—' : '${bird['ring_number']} (${bird['hatch_year']})'}</li>';
    final sire = _birds[b['sire_id']];
    final dam = _birds[b['dam_id']];
    return '<html dir="rtl"><body><h1>${b['ring_number']}</h1><ul>'
        '${row(sire, 'الأب')}${row(dam, 'الأم')}'
        '${row(_birds[sire?['sire_id']], 'جد الأب')}${row(_birds[sire?['dam_id']], 'جدة الأب')}'
        '${row(_birds[dam?['sire_id']], 'جد الأم')}${row(_birds[dam?['dam_id']], 'جدة الأم')}'
        '</ul></body></html>';
  }

  MockReply _pedigreeGetAll(Map<String, String> q) {
    final list = _filterBirds({...q, 'foster': '0'}, searchKey: 'ring_number');
    if (_s(q['search']) != null) {
      final search = _s(q['search'])!.toLowerCase();
      list.retainWhere((e) => '${e['ring_number']}'.toLowerCase().contains(search));
    }
    final size = math.max(1, _i(q['per_page']) ?? 12);
    final page = math.max(1, _i(q['page']) ?? 1);
    return _ok(
      [for (final e in _slice(list, page, size)) _birdJson(e, withImages: false)],
      paging: _paging(list.length, page, size),
    );
  }

  ///endregion Pedigree

  ///region Foster birds & schedule

  List<String> _eggDatesOf(Map<String, dynamic> bird) => ((bird['egg_dates'] as List?) ?? const []).map((e) => '$e').toList();

  void _setEggDates(Map<String, dynamic> bird, List<String> dates) {
    final unique = dates.map((e) => _d(e)).whereType<DateTime>().map(mockYmd).toSet().toList()..sort((a, b) => b.compareTo(a));
    bird['egg_dates'] = unique.isEmpty ? null : unique;
    bird['updated_at'] = mockIso(DateTime.now().toUtc());
  }

  bool _fosterInCurrentPair(int fosterId) => _breedings.values.any(
        (r) => (r['first_foster'] == fosterId || r['second_foster'] == fosterId) && r['status'] == 'in_progress',
      );

  Map<String, dynamic> _fosterScheduleItem(Map<String, dynamic> bird) {
    final dates = _eggDatesOf(bird);
    final latest = dates.isEmpty ? null : _d(dates.first);
    final daysAgo = latest == null ? null : _today.difference(latest).inDays;
    final status = latest == null ? 'no_egg_data' : (daysAgo! <= 10 ? 'available' : 'too_old');
    return {
      'bird': _birdJson(bird, depth: 0, withImages: false),
      'most_recent_laid_egg': latest == null ? null : mockYmd(latest),
      'days_ago': daysAgo,
      'status': status,
      'is_used': bird['is_used'] == true,
      'is_in_breeding_pair': _fosterInCurrentPair(bird['id'] as int),
    };
  }

  List<int> _seasonYears() {
    final years = <int>{_today.year, ..._breedings.values.map((e) => e['season'] as int), ..._boxLimits.keys}.toList()..sort((a, b) => b.compareTo(a));
    return years;
  }

  MockReply _fosterSchedule(Map<String, String> q) {
    final fosters = _birds.values.where((e) => e['is_foster'] == true).toList()..sort((a, b) => (a['cage_number'] as int? ?? 0).compareTo(b['cage_number'] as int? ?? 0));
    return _ok({
      'foster_schedule': [for (final f in fosters) _fosterScheduleItem(f)],
      'years': _seasonYears(),
      'current_year': '${_i(q['year']) ?? _today.year}',
    });
  }

  MockReply _fosterAvailable(Map<String, String> q) {
    final fosters = _birds.values.where((e) => e['is_foster'] == true && _fosterScheduleItem(e)['status'] == 'available' && e['is_used'] != true);
    return _ok({
      'foster_birds': [for (final f in fosters) _birdJson(f, depth: 0, withImages: false, withFoster: true)],
      'year': _i(q['year']) ?? _today.year,
    });
  }

  MockReply _releaseEgg(int? fosterId) {
    final bird = _birds[fosterId];
    if (bird == null || bird['is_foster'] != true) return _notFound('الحاضن غير موجود');
    bird['is_used'] = false;
    for (final r in _breedings.values) {
      if (r['status'] != 'in_progress') continue;
      if (r['first_foster'] == fosterId) r['first_foster'] = null;
      if (r['second_foster'] == fosterId) r['second_foster'] = null;
    }
    bird['updated_at'] = mockIso(DateTime.now().toUtc());
    return _ok(_fosterScheduleItem(bird), message: 'تم تفريغ الحاضن وأصبح متاحاً');
  }

  int? _latestBreedingForFoster(int fosterId) {
    final records = _sortedBreedings().where((r) => r['first_foster'] == fosterId || r['second_foster'] == fosterId).toList();
    return records.isEmpty ? null : records.first['id'] as int;
  }

  MockReply _getEggDates(int? fosterId) {
    final bird = _birds[fosterId];
    if (bird == null) return _notFound('الحاضن غير موجود');
    return _ok({
      'bird_id': fosterId,
      'egg_dates': _eggDatesOf(bird),
      'breeding_id': _latestBreedingForFoster(fosterId!),
    });
  }

  MockReply _addEggDate(int? fosterId, Map<String, dynamic> b) {
    final bird = _birds[fosterId];
    if (bird == null) return _notFound('الحاضن غير موجود');
    final date = _d(b['egg_date']);
    if (date == null) return _fail('تاريخ البيض مطلوب');
    if (date.isAfter(_today)) return _fail('لا يمكن أن يكون تاريخ البيض في المستقبل');
    final dates = _eggDatesOf(bird);
    if (dates.contains(mockYmd(date))) return _fail('هذا التاريخ مسجل مسبقاً');
    _setEggDates(bird, [...dates, mockYmd(date)]);
    return _ok({'bird_id': fosterId, 'egg_dates': _eggDatesOf(bird)}, message: 'تمت إضافة تاريخ البيض');
  }

  MockReply _removeEggDate(int? fosterId, Map<String, dynamic> b) {
    final bird = _birds[fosterId];
    if (bird == null) return _notFound('الحاضن غير موجود');
    final date = _d(b['egg_date']);
    if (date == null) return _fail('تاريخ البيض مطلوب');
    _setEggDates(bird, _eggDatesOf(bird).where((e) => e != mockYmd(date)).toList());
    return _ok({'bird_id': fosterId, 'egg_dates': _eggDatesOf(bird)}, message: 'تم حذف تاريخ البيض');
  }

  MockReply _putEggDates(int? fosterId, Map<String, dynamic> b) {
    final bird = _birds[fosterId];
    if (bird == null) return _notFound('الحاضن غير موجود');
    _setEggDates(bird, _strings(b, 'egg_dates'));
    return _ok({'bird_id': fosterId, 'egg_dates': _eggDatesOf(bird)}, message: 'تم تحديث تواريخ البيض');
  }

  ///endregion Foster birds & schedule

  ///region Breeding

  MockReply? _routeBreeding(String m, List<String> s, Map<String, String> q, Map<String, dynamic> b) {
    final n = s.length;
    if (n == 2) {
      switch (s[1]) {
        case 'create':
          return _breedingCreate(q);
        case 'setBoxLimit':
          return _setBoxLimit(b);
        case 'getBoxLimit':
          final year = _i(q['year']) ?? _i(q['season']) ?? _today.year;
          return _ok({'year': year, 'box_limit': '${_boxLimits[year] ?? 16}'});
        case 'getAll':
          return _breedingList(q, null);
        case 'upsert':
          return _breedingUpsert(b);
        case 'delete':
          return _breedingDelete(_i(q['id']) ?? _i(b['id']));
      }
      final id = _i(s[1]);
      if (id == null) return null;
      if (m == 'DELETE') return _breedingDelete(id);
      final record = _breedings[id];
      if (record == null) return _notFound('سجل التزاوج غير موجود');
      return _ok(_breedingJson(record));
    }
    if (n == 3 && s[1] == 'byBird') return _breedingList(q, _i(s[2]));
    if (n == 3 && s[2] == 'addYoungster') return _addYoungster(_i(s[1]), b);
    return null;
  }

  List<Map<String, dynamic>> _sortedBreedings() => _breedings.values.toList()
    ..sort((a, b) {
      final season = (b['season'] as int).compareTo(a['season'] as int);
      if (season != 0) return season;
      return (int.tryParse('${a['box']}') ?? 0).compareTo(int.tryParse('${b['box']}') ?? 0);
    });

  String? _isoOrNull(dynamic d) => d is DateTime ? mockIso(d) : null;

  int _youngstersOf(Map<String, dynamic> r) => (r['y1'] != null && _birds[r['y1']] != null ? 1 : 0) + (r['y2'] != null && _birds[r['y2']] != null ? 1 : 0);

  Map<String, dynamic> _breedingJson(Map<String, dynamic> r) => {
        'id': r['id'],
        'breeding_season': r['season'],
        'pair_id': r['pair_id'],
        'box_number': '${r['box']}',
        'cock_bird_id': r['cock'] == null ? null : '${r['cock']}',
        'hen_bird_id': r['hen'] == null ? null : '${r['hen']}',
        'mating_date': _isoOrNull(r['mating']),
        'first_egg_date': _isoOrNull(r['first_egg']),
        'first_egg_foster_id': r['first_foster'] == null ? null : '${r['first_foster']}',
        'second_egg_date': _isoOrNull(r['second_egg']),
        'second_egg_foster_id': r['second_foster'] == null ? null : '${r['second_foster']}',
        'youngster1_id': r['y1'] == null ? null : '${r['y1']}',
        'youngster2_id': r['y2'] == null ? null : '${r['y2']}',
        'notes': r['notes'],
        'created_at': r['created_at'],
        'updated_at': r['updated_at'],
        'pair_status': r['status'],
        'health_observations': r['health'],
        'behavior_notes': r['behavior'],
        'compatibility_notes': r['compatibility'],
        'first_egg_hatch_date': _isoOrNull(r['first_hatch']),
        'second_egg_hatch_date': _isoOrNull(r['second_hatch']),
        'youngsters_count': _youngstersOf(r),
        'cock_bird': _birdShort(r['cock'] as int?),
        'hen_bird': _birdShort(r['hen'] as int?),
        'first_egg_foster': _birdShort(r['first_foster'] as int?),
        'second_egg_foster': _birdShort(r['second_foster'] as int?),
        'youngster1': _birdShort(r['y1'] as int?),
        'youngster2': _birdShort(r['y2'] as int?),
      };

  MockReply _breedingList(Map<String, String> q, int? birdId) {
    final seasonParam = _s(q['season']);
    final season = seasonParam == null || seasonParam == 'all' ? null : _i(seasonParam);

    final records = _sortedBreedings().where((r) {
      if (season != null && r['season'] != season) return false;
      if (birdId != null && r['cock'] != birdId && r['hen'] != birdId) return false;
      return true;
    }).toList();

    final totalYoungsters = records.fold<int>(0, (sum, r) => sum + _youngstersOf(r));

    // Best pairs: grouped by cock-hen, ranked by youngsters then breedings.
    final pairs = <String, Map<String, dynamic>>{};
    for (final r in records) {
      if (r['cock'] == null || r['hen'] == null) continue;
      final key = '${r['cock']}-${r['hen']}';
      final pair = pairs.putIfAbsent(key, () => {'cock': r['cock'], 'hen': r['hen'], 'total_youngsters': 0, 'breeding_count': 0});
      pair['total_youngsters'] = (pair['total_youngsters'] as int) + _youngstersOf(r);
      pair['breeding_count'] = (pair['breeding_count'] as int) + 1;
    }
    final bestPairs = pairs.entries.where((e) => (e.value['total_youngsters'] as int) > 0).toList()
      ..sort((a, b) {
        final y = (b.value['total_youngsters'] as int).compareTo(a.value['total_youngsters'] as int);
        return y != 0 ? y : (b.value['breeding_count'] as int).compareTo(a.value['breeding_count'] as int);
      });

    final limitYear = season ?? _today.year;
    return _ok({
      'breeding_records': [for (final r in records) _breedingJson(r)],
      'season': seasonParam ?? 'all',
      'current_year': _today.year,
      'statistics': {
        'total_pairs': records.length,
        'total_youngsters': totalYoungsters,
        'avg_youngsters_per_pair': (records.isEmpty ? 0 : totalYoungsters / records.length).toStringAsFixed(2),
      },
      'best_pairs': [
        for (final e in bestPairs.take(3))
          {
            'cock_bird': _birdShort(e.value['cock'] as int?),
            'hen_bird': _birdShort(e.value['hen'] as int?),
            'total_youngsters': e.value['total_youngsters'],
            'breeding_count': e.value['breeding_count'],
            'pair_key': e.key,
          },
      ],
      'health_issues': [
        for (final r in records)
          if (r['health'] != null) {'breeding_id': r['id'], 'box_number': '${r['box']}', 'note': r['health']},
      ],
      'notes': [
        for (final r in records)
          if (r['notes'] != null) {'breeding_id': r['id'], 'box_number': '${r['box']}', 'note': r['notes']},
      ],
      'box_limit': '${_boxLimits[limitYear] ?? 16}',
    });
  }

  MockReply _breedingCreate(Map<String, String> q) {
    final season = _i(q['breeding_season']) ?? _i(q['season']) ?? _today.year;
    final limit = _boxLimits[season] ?? 16;
    final alive = _activeBirds().where((e) => e['status'] != 'Dead' && e['status'] != 'Sold').toList()
      ..sort((a, b) => '${a['ring_number']}'.compareTo('${b['ring_number']}'));
    final fosters = _birds.values.where((e) => e['is_foster'] == true).toList();
    final pairDate = _today;
    final firstEgg = pairDate.add(const Duration(days: 8));
    return _ok({
      'years': _seasonYears(),
      'current_year': '$season',
      'boxes': [for (var i = 1; i <= limit; i++) i],
      'box_limit': '$limit',
      'cock_birds': [for (final e in alive.where((e) => e['sex'] == 'Cock')) _birdJson(e, depth: 0, withImages: false)],
      'hen_birds': [for (final e in alive.where((e) => e['sex'] == 'Hen')) _birdJson(e, depth: 0, withImages: false)],
      'foster_birds': [for (final e in fosters) _birdJson(e, depth: 0, withImages: false, withFoster: true)],
      'default_dates': {
        'pair_date': mockYmd(pairDate),
        'first_egg_date': mockYmd(firstEgg),
        'second_egg_date': mockYmd(firstEgg.add(const Duration(days: 2))),
        'first_egg_hatch': mockYmd(firstEgg.add(const Duration(days: 18))),
        'second_egg_hatch': mockYmd(firstEgg.add(const Duration(days: 20))),
      },
    });
  }

  MockReply _setBoxLimit(Map<String, dynamic> b) {
    final season = _i(b['season']) ?? _i(b['year']) ?? _i(b['breeding_season']) ?? _today.year;
    final limit = _i(b['box_limit']) ?? _i(b['limit']);
    if (limit == null || limit < 1) return _fail('عدد الصناديق يجب أن يكون 1 على الأقل');
    final usedBoxes = _breedings.values.where((r) => r['season'] == season).map((r) => int.tryParse('${r['box']}') ?? 0);
    final maxUsed = usedBoxes.isEmpty ? 0 : usedBoxes.reduce(math.max);
    if (limit < maxUsed) return _fail('الصندوق رقم $maxUsed مستخدم في هذا الموسم، لا يمكن تقليل العدد إلى $limit');
    _boxLimits[season] = limit;
    return _ok({'season': season, 'box_limit': '$limit'}, message: 'تم تحديث عدد الصناديق');
  }

  MockReply _breedingUpsert(Map<String, dynamic> b) {
    final id = _i(b['id']);
    final existing = id == null ? null : _breedings[id];
    if (id != null && existing == null) return _notFound('سجل التزاوج غير موجود');

    final season = _i(b['breeding_season']) ?? existing?['season'] as int? ?? _today.year;
    final cock = _i(b['cock_bird_id']) ?? existing?['cock'] as int?;
    final hen = _i(b['hen_bird_id']) ?? existing?['hen'] as int?;
    final box = _s(b['box_number']) ?? existing?['box'] as String?;

    if (cock == null || cock == 0 || _birds[cock] == null) return _fail('يرجى اختيار الذكر');
    if (hen == null || hen == 0 || _birds[hen] == null) return _fail('يرجى اختيار الأنثى');
    if (box == null) return _fail('يرجى اختيار رقم الصندوق');
    final limit = _boxLimits[season] ?? 16;
    final boxNumber = int.tryParse(box);
    if (boxNumber != null && boxNumber > limit) return _fail('رقم الصندوق أكبر من الحد المسموح ($limit) لموسم $season');
    final boxTaken = _breedings.values.any((r) => r['id'] != id && r['season'] == season && '${r['box']}' == box && r['status'] == 'in_progress');
    if (boxTaken) return _fail('الصندوق $box مشغول بزوج آخر في موسم $season');

    final recordId = existing == null ? _id() : id!;
    final nowIso = mockIso(DateTime.now().toUtc());
    final r = existing ??
        <String, dynamic>{
          'id': recordId,
          'pair_id': 'PAIR-${(0x68B19E + recordId * 104729).toRadixString(16).toUpperCase()}',
          'y1': null,
          'y2': null,
          'created_at': nowIso,
        };

    DateTime? date(String key, String internal) => b.containsKey(key) ? _d(b[key]) : r[internal] as DateTime?;
    int? foster(String key, String internal) {
      if (!b.containsKey(key)) return r[internal] as int?;
      final v = _i(b[key]);
      return v == null || v == 0 || _birds[v]?['is_foster'] != true ? null : v;
    }

    String? text(String key, String internal) => b.containsKey(key) ? _s(b[key]) : r[internal] as String?;

    final previousFosters = {r['first_foster'], r['second_foster']};

    r
      ..['season'] = season
      ..['box'] = box
      ..['cock'] = cock
      ..['hen'] = hen
      ..['status'] = _s(b['pair_status']) ?? r['status'] ?? 'in_progress'
      ..['mating'] = date('mating_date', 'mating')
      ..['first_egg'] = date('first_egg_date', 'first_egg')
      ..['second_egg'] = date('second_egg_date', 'second_egg')
      ..['first_hatch'] = date('first_egg_hatch_date', 'first_hatch')
      ..['second_hatch'] = date('second_egg_hatch_date', 'second_hatch')
      ..['first_foster'] = foster('first_egg_foster_id', 'first_foster')
      ..['second_foster'] = foster('second_egg_foster_id', 'second_foster')
      ..['health'] = text('health_observations', 'health')
      ..['behavior'] = text('behavior_notes', 'behavior')
      ..['compatibility'] = text('compatibility_notes', 'compatibility')
      ..['notes'] = text('notes', 'notes')
      ..['updated_at'] = nowIso;

    // Keep the foster "used" flags in sync.
    for (final f in {...previousFosters, r['first_foster'], r['second_foster']}) {
      final fosterBird = _birds[f];
      if (fosterBird != null) fosterBird['is_used'] = _fosterInCurrentPair(f as int) || r['first_foster'] == f || r['second_foster'] == f;
    }

    _breedings[recordId] = r;
    return _ok(_breedingJson(r), message: existing == null ? 'تمت إضافة سجل التزاوج' : 'تم تحديث سجل التزاوج');
  }

  MockReply _breedingDelete(int? id) {
    final r = _breedings.remove(id);
    if (r == null) return _notFound('سجل التزاوج غير موجود');
    for (final f in [r['first_foster'], r['second_foster']]) {
      final fosterBird = _birds[f];
      if (fosterBird != null) fosterBird['is_used'] = _fosterInCurrentPair(f as int);
    }
    return _ok(null, message: 'تم حذف سجل التزاوج');
  }

  MockReply _addYoungster(int? breedingId, Map<String, dynamic> b) {
    final r = _breedings[breedingId];
    if (r == null) return _notFound('سجل التزاوج غير موجود');
    final requestedSlot = _i(b['slot']) ?? _i(b['youngster']) ?? _i(b['egg']);
    final slot = requestedSlot == 2 || (requestedSlot == null && r['y1'] != null && _birds[r['y1']] != null) ? 'y2' : 'y1';
    if (r[slot] != null && _birds[r[slot]] != null) return _fail('تم تسجيل صغيرين لهذا الزوج مسبقاً');

    final existingBirdId = _i(b['bird_id']) ?? _i(b['youngster_id']);
    int youngsterId;
    if (existingBirdId != null && _birds[existingBirdId] != null) {
      youngsterId = existingBirdId;
      _birds[youngsterId]!
        ..['sire_id'] = r['cock']
        ..['dam_id'] = r['hen'];
    } else {
      final ring = _s(b['ring_number']);
      if (ring == null) return _fail('رقم الحلقة مطلوب');
      if (_activeBirds().any((e) => '${e['ring_number']}'.toLowerCase() == ring.toLowerCase())) return _fail('رقم الحلقة $ring مستخدم لطائر آخر');
      youngsterId = _nextBirdId();
      final cock = _birds[r['cock']];
      _addBird(
        id: youngsterId,
        ring: ring,
        sex: _s(b['sex']) ?? 'Cock',
        year: _i(b['hatch_year']) ?? r['season'] as int,
        color: _i(b['color_id']) ?? cock?['color_id'] as int? ?? 1,
        modifier: _i(b['color_modifier_id']),
        sire: r['cock'] as int?,
        dam: r['hen'] as int?,
        cage: _i(b['cage_number']),
        remarks: _s(b['remarks']),
        created: mockIso(DateTime.now().toUtc()),
      );
    }
    r[slot] = youngsterId;
    if (r['status'] == 'in_progress') r['status'] = 'successful';
    r['updated_at'] = mockIso(DateTime.now().toUtc());
    return _ok(_breedingJson(r), message: 'تمت إضافة الصغير');
  }

  ///endregion Breeding

  ///region Health

  Map<String, dynamic>? _typeById(List<Map<String, dynamic>> types, int? id) {
    for (final t in types) {
      if (t['id'] == id) return t;
    }
    return null;
  }

  Map<String, dynamic> _vaccineJson(Map<String, dynamic> r) => {
        'id': r['id'],
        'bird_id': '${r['bird_id']}',
        'vaccine_type_id': '${r['type_id']}',
        'date_administered': _isoOrNull(r['date']),
        'next_due_date': _isoOrNull(r['next']),
        'frequency': r['frequency'],
        'end_date': _isoOrNull(r['end']),
        'notes': r['notes'],
        'created_at': r['created_at'],
        'updated_at': r['updated_at'],
        'bird': _birdShort(r['bird_id'] as int?),
        'vaccine_type': _typeById(MockSeed.vaccineTypes, r['type_id'] as int?),
      };

  Map<String, dynamic> _preventionJson(Map<String, dynamic> r) => {
        'id': r['id'],
        'bird_id': '${r['bird_id']}',
        'prevention_type_id': '${r['type_id']}',
        'administered_at': _isoOrNull(r['date']),
        'next_due_date': _isoOrNull(r['next']),
        'dosage': r['dosage'] ?? '',
        'frequency': r['frequency'],
        'end_date': _isoOrNull(r['end']),
        'notes': r['notes'],
        'created_at': r['created_at'],
        'updated_at': r['updated_at'],
        'bird': _birdShort(r['bird_id'] as int?),
        'prevention_type': _typeById(MockSeed.preventionTypes, r['type_id'] as int?),
      };

  Map<String, dynamic> _diseaseJson(Map<String, dynamic> r) => {
        'id': r['id'],
        'bird_id': '${r['bird_id']}',
        'disease_type_id': '${r['type_id']}',
        'diagnosed_at': _isoOrNull(r['date']),
        'symptoms': r['symptoms'] ?? '',
        'treatment': r['treatment'] ?? '',
        'dosage': r['dosage'],
        'frequency': r['frequency'],
        'end_date': _isoOrNull(r['end']),
        'next_checkup_at': r['checkup'] is DateTime ? mockYmd(r['checkup'] as DateTime) : null,
        'notes': r['notes'],
        'created_at': r['created_at'],
        'updated_at': r['updated_at'],
        'bird': _birdShort(r['bird_id'] as int?),
        'disease_type': _typeById(MockSeed.diseaseTypes, r['type_id'] as int?),
      };

  MockReply? _routeHealth(String m, List<String> s, Map<String, String> q, Map<String, dynamic> b) {
    final path = s.join('/');
    if (path == 'health/getAll') return _healthDashboard(q);
    if (path == 'health/predefined-items') {
      return _ok({
        'vaccine_types': MockSeed.vaccineTypes,
        'disease_types': MockSeed.diseaseTypes,
        'prevention_types': MockSeed.preventionTypes,
      });
    }
    if (s.length != 3) return null;

    final kind = s[1];
    final action = s[2];
    final store = switch (kind) {
      'vaccines' => _vaccines,
      'diseases' => _diseases,
      'preventions' => _preventions,
      _ => null,
    };
    if (store == null) return null;

    switch (action) {
      case 'getAll':
        return _ok(_grouped(kind, q));
      case 'get':
        final record = store[_i(q['id'])];
        if (record == null) return _notFound('السجل غير موجود');
        return _ok(_recordJson(kind, record));
      case 'delete':
        final id = _i(q['id']) ?? _i(b['id']);
        if (store.remove(id) == null) return _notFound('السجل غير موجود');
        _cleanupTasks();
        return _ok(null, message: 'تم حذف السجل');
      case 'upsert':
        return _healthUpsert(kind, store, b);
    }
    return null;
  }

  Map<String, dynamic> _recordJson(String kind, Map<String, dynamic> r) => switch (kind) {
        'vaccines' => _vaccineJson(r),
        'diseases' => _diseaseJson(r),
        _ => _preventionJson(r),
      };

  List<Map<String, dynamic>> _grouped(String kind, Map<String, String> q) {
    final birdId = _i(q['bird_id']);
    final typeId = _i(q['type_id']) ?? _i(q['id']);
    final store = kind == 'vaccines' ? _vaccines : (kind == 'diseases' ? _diseases : _preventions);
    final types = kind == 'vaccines' ? MockSeed.vaccineTypes : (kind == 'diseases' ? MockSeed.diseaseTypes : MockSeed.preventionTypes);
    final isDisease = kind == 'diseases';
    final outerKey = isDisease ? 'diagnosedGroups' : 'administeredGroups';
    final outerDateKey = isDisease ? 'diagnosed_date' : 'administered_date';
    final innerKey = isDisease ? 'nextDosageGroups' : 'nextDueGroups';
    final innerDateField = isDisease ? 'checkup' : 'next';

    final records = store.values.where((r) {
      if (_birds[r['bird_id']] == null) return false;
      if (birdId != null && r['bird_id'] != birdId) return false;
      if (typeId != null && r['type_id'] != typeId) return false;
      return true;
    }).toList();

    final out = <Map<String, dynamic>>[];
    for (final type in types) {
      final ofType = records.where((r) => r['type_id'] == type['id']).toList();
      if (ofType.isEmpty) continue;

      final byDate = <String, List<Map<String, dynamic>>>{};
      for (final r in ofType) {
        byDate.putIfAbsent(mockYmd(r['date'] as DateTime), () => []).add(r);
      }
      final outerDates = byDate.keys.toList()..sort((a, b) => b.compareTo(a));

      out.add({
        'type': type,
        outerKey: [
          for (final date in outerDates)
            () {
              final byNext = <String, List<Map<String, dynamic>>>{};
              for (final r in byDate[date]!) {
                final next = r[innerDateField] as DateTime?;
                byNext.putIfAbsent(next == null ? '' : mockYmd(next), () => []).add(r);
              }
              final innerDates = byNext.keys.toList()
                ..sort((a, b) {
                  if (a.isEmpty) return 1;
                  if (b.isEmpty) return -1;
                  return a.compareTo(b);
                });
              return {
                outerDateKey: date,
                innerKey: [
                  for (final next in innerDates)
                    {
                      'date': next.isEmpty ? null : next,
                      'datetime': next.isEmpty ? null : mockIso(DateTime.parse(next)),
                      'records': [for (final r in byNext[next]!) _recordJson(kind, r)],
                      'count': byNext[next]!.length,
                    },
                ],
                'count': byDate[date]!.length,
              };
            }(),
        ],
        'count': ofType.length,
      });
    }

    // Most recently used types first.
    DateTime latest(Map<String, dynamic> group) => DateTime.parse((group[outerKey] as List).first[outerDateKey] as String);
    out.sort((a, b) => latest(b).compareTo(latest(a)));
    return out;
  }

  MockReply _healthUpsert(String kind, Map<int, Map<String, dynamic>> store, Map<String, dynamic> b) {
    final id = _i(b['id']);
    final existing = id == null ? null : store[id];
    if (id != null && existing == null) return _notFound('السجل غير موجود');

    final typeKey = switch (kind) {
      'vaccines' => 'vaccine_type_id',
      'diseases' => 'disease_type_id',
      _ => 'prevention_type_id',
    };
    final types = switch (kind) {
      'vaccines' => MockSeed.vaccineTypes,
      'diseases' => MockSeed.diseaseTypes,
      _ => MockSeed.preventionTypes,
    };

    var birdIds = _ids(b, 'bird_ids');
    if (birdIds.isEmpty && _i(b['bird_id']) != null) birdIds = [_i(b['bird_id'])!];
    if (birdIds.isEmpty && existing != null) birdIds = [existing['bird_id'] as int];
    birdIds = birdIds.where((e) => _birds.containsKey(e)).toList();
    if (birdIds.isEmpty) return _fail('يرجى اختيار طائر واحد على الأقل');

    final typeId = _i(b[typeKey]) ?? existing?['type_id'] as int?;
    if (typeId == null || _typeById(types, typeId) == null) {
      return _fail(switch (kind) {
        'vaccines' => 'يرجى اختيار نوع اللقاح',
        'diseases' => 'يرجى اختيار نوع المرض',
        _ => 'يرجى اختيار نوع الوقاية',
      });
    }

    final dateKey = kind == 'diseases' ? 'diagnosed_at' : 'administered_at';
    final date = _d(b[dateKey]) ?? _d(b['date_administered']) ?? existing?['date'] as DateTime? ?? _today;
    final frequency = b.containsKey('frequency') ? _s(b['frequency']) : existing?['frequency'] as String?;
    final end = b.containsKey('end_date') ? _d(b['end_date']) : existing?['end'] as DateTime?;
    final notes = b.containsKey('notes') ? _s(b['notes']) : existing?['notes'] as String?;

    var next = _nextByFrequency(date, frequency);
    // Keep the next due date moving forward from today for recurring items.
    while (next != null && frequency != null && next.isBefore(_today) && (end == null || !next.isAfter(end))) {
      next = _nextByFrequency(next, frequency);
    }
    if (next != null && end != null && next.isAfter(end)) next = null;

    final nowIso = mockIso(DateTime.now().toUtc());
    final saved = <Map<String, dynamic>>[];
    for (var i = 0; i < birdIds.length; i++) {
      final isUpdate = i == 0 && existing != null;
      final r = isUpdate ? existing : <String, dynamic>{'id': _id(), 'created_at': nowIso};
      r
        ..['bird_id'] = birdIds[i]
        ..['type_id'] = typeId
        ..['date'] = date
        ..['frequency'] = frequency
        ..['end'] = end
        ..['notes'] = notes
        ..['updated_at'] = nowIso;
      if (kind == 'diseases') {
        r
          ..['symptoms'] = b.containsKey('symptoms') ? _s(b['symptoms']) ?? '' : r['symptoms'] ?? ''
          ..['treatment'] = b.containsKey('treatment') ? _s(b['treatment']) ?? '' : r['treatment'] ?? ''
          ..['dosage'] = b.containsKey('dosage') ? _s(b['dosage']) : r['dosage']
          ..['checkup'] = _d(b['next_checkup_at']) ?? next ?? date.add(const Duration(days: 7));
      } else {
        r['next'] = b.containsKey('next_due_date') ? _d(b['next_due_date']) : next;
        if (kind == 'preventions') r['dosage'] = b.containsKey('dosage') ? _s(b['dosage']) ?? '' : r['dosage'] ?? '';
      }
      store[r['id'] as int] = r;
      saved.add(r);
    }

    // New recurring treatments get their first dosage task.
    final taskDate = kind == 'diseases' ? saved.first['checkup'] as DateTime? : saved.first['next'] as DateTime?;
    if (existing == null && frequency != null && taskDate != null) {
      final taskId = _id();
      _addTask(taskId, switch (kind) { 'vaccines' => 'vaccine', 'diseases' => 'disease', _ => 'prevention' }, [for (final r in saved) r['id'] as int],
          taskDate.difference(_today).inDays, 'pending');
    }

    final json = [for (final r in saved) _recordJson(kind, r)];
    return _ok(json.length == 1 ? json.first : json, message: existing == null ? 'تم حفظ السجل بنجاح' : 'تم تحديث السجل');
  }

  MockReply _healthDashboard(Map<String, String> q) {
    final birdId = _i(q['bird_id']);
    bool forBird(Map<String, dynamic> r) => _birds[r['bird_id']] != null && (birdId == null || r['bird_id'] == birdId);
    final horizon = _today.add(const Duration(days: 30));

    bool upcoming(Map<String, dynamic> r) {
      final next = r['next'] as DateTime?;
      return next != null && !next.isBefore(_today) && !next.isAfter(horizon);
    }

    final upcomingVaccines = _vaccines.values.where((r) => forBird(r) && upcoming(r)).toList()
      ..sort((a, b) => (a['next'] as DateTime).compareTo(b['next'] as DateTime));
    final upcomingPreventions = _preventions.values.where((r) => forBird(r) && upcoming(r)).toList()
      ..sort((a, b) => (a['next'] as DateTime).compareTo(b['next'] as DateTime));
    final activeDiseases = _diseases.values.where((r) {
      final end = r['end'] as DateTime?;
      return forBird(r) && r['checkup'] != null && (end == null || !end.isBefore(_today));
    }).toList()
      ..sort((a, b) => (b['date'] as DateTime).compareTo(a['date'] as DateTime));

    return _ok({
      'upcoming_vaccines': [for (final r in upcomingVaccines) _vaccineJson(r)],
      'upcoming_preventions': [for (final r in upcomingPreventions) _preventionJson(r)],
      'active_diseases': [for (final r in activeDiseases) _diseaseJson(r)],
      'statistics': {
        'total_birds': birdId == null ? _activeBirds().where((e) => e['status'] != 'Dead' && e['status'] != 'Sold').length : 1,
        'total_vaccines': _vaccines.values.where(forBird).length,
        'total_preventions': _preventions.values.where(forBird).length,
        'active_diseases': activeDiseases.length,
      },
      'bird_id': birdId,
    });
  }

  ///endregion Health

  ///region Dosage tasks

  Map<String, dynamic>? _taskRecord(String kind, int recordId) => switch (kind) {
        'disease' => _diseases[recordId],
        'vaccine' => _vaccines[recordId],
        _ => _preventions[recordId],
      };

  void _cleanupTasks() {
    for (final task in _tasks.values) {
      final kind = task['kind'] as String;
      (task['record_ids'] as List).removeWhere((id) => _taskRecord(kind, id as int) == null);
      (task['sub'] as List).removeWhere((sub) => _taskRecord(kind, sub['record_id'] as int) == null);
    }
    _tasks.removeWhere((_, task) => (task['record_ids'] as List).isEmpty);
  }

  String _taskStatus(Map<String, dynamic> t) {
    final status = t['status'] as String;
    if (status == 'pending' && (t['due'] as DateTime).isBefore(_today)) return 'overdue';
    return status;
  }

  Map<String, dynamic> _taskJson(Map<String, dynamic> t) {
    final kind = t['kind'] as String;
    final records = [for (final id in (t['record_ids'] as List).cast<int>()) _taskRecord(kind, id)].whereType<Map<String, dynamic>>().toList();
    final first = records.isEmpty ? null : records.first;
    final status = _taskStatus(t);

    final typeName = switch (kind) {
      'disease' => (_typeById(MockSeed.diseaseTypes, first?['type_id'] as int?)?['name'] as Map?)?['ar'],
      'vaccine' => (_typeById(MockSeed.vaccineTypes, first?['type_id'] as int?)?['name'] as Map?)?['ar'],
      _ => (_typeById(MockSeed.preventionTypes, first?['type_id'] as int?)?['name'] as Map?)?['ar'],
    };
    final title = switch (kind) {
      'disease' => 'جرعة علاج: ${typeName ?? ''}',
      'vaccine' => 'موعد تحصين: ${typeName ?? ''}',
      _ => 'جرعة وقائية: ${typeName ?? ''}',
    };
    final description = switch (kind) {
      'disease' => [first?['treatment'], first?['dosage']].whereType<String>().where((e) => e.isNotEmpty).join(' — '),
      'vaccine' => first?['notes'] as String? ?? 'جرعة ${typeName ?? ''} حسب البرنامج',
      _ => [first?['dosage'], first?['notes']].whereType<String>().where((e) => e.isNotEmpty).join(' — '),
    };

    Map<String, dynamic>? birdSummary(int? birdId) {
      final bird = _birds[birdId];
      if (bird == null) return null;
      return {
        'id': bird['id'],
        'ring_number': bird['ring_number'],
        'hatch_year': bird['hatch_year'],
        'is_foster': bird['is_foster'] == true,
        'cage_number': bird['cage_number'],
      };
    }

    final recordKey = switch (kind) { 'disease' => 'disease_record', 'vaccine' => 'vaccination_record', _ => 'prevention_record' };

    return {
      'id': t['id'],
      'title': title,
      'description': description.isEmpty ? null : description,
      'due_date': mockYmd(t['due'] as DateTime),
      'status': status,
      'birds_count': records.length,
      'tasks': [
        for (final sub in (t['sub'] as List).cast<Map<String, dynamic>>())
          if (_taskRecord(kind, sub['record_id'] as int) != null)
            {
              'id': sub['id'],
              'status': sub['status'] == 'pending' && status == 'overdue' ? 'overdue' : sub['status'],
              recordKey: {
                'id': sub['record_id'],
                'bird': birdSummary(_taskRecord(kind, sub['record_id'] as int)!['bird_id'] as int?),
              },
            },
      ],
      'disease_record': kind == 'disease' && first != null ? _diseaseJson(first) : null,
      'vaccination_record': kind == 'vaccine' && first != null ? _vaccineJson(first) : null,
      'prevention_record': kind == 'prevention' && first != null ? _preventionJson(first) : null,
      'completed_at': t['completed_at'],
      'notes': t['notes'],
      'created_at': t['created_at'],
      'updated_at': t['updated_at'],
    };
  }

  MockReply _dosageGetAll(Map<String, String> q) {
    final status = _s(q['status']);
    final from = _d(q['date_from']);
    final to = _d(q['date_to']);
    final page = math.max(1, _i(q['page']) ?? 1);
    final size = math.max(1, _i(q['per_page']) ?? dosagePageSize);

    final inRange = _tasks.values.where((t) {
      final due = t['due'] as DateTime;
      if (from != null && due.isBefore(from)) return false;
      if (to != null && due.isAfter(to)) return false;
      return true;
    }).toList()
      ..sort((a, b) {
        final c = (a['due'] as DateTime).compareTo(b['due'] as DateTime);
        return c != 0 ? c : (a['id'] as int).compareTo(b['id'] as int);
      });

    final stats = {
      'total': inRange.length,
      'pending': inRange.where((t) => _taskStatus(t) == 'pending').length,
      'completed': inRange.where((t) => _taskStatus(t) == 'completed').length,
      'overdue': inRange.where((t) => _taskStatus(t) == 'overdue').length,
      'skipped': inRange.where((t) => _taskStatus(t) == 'skipped').length,
    };

    final filtered = status == null ? inRange : inRange.where((t) => _taskStatus(t) == status).toList();
    final totalPages = math.max(1, (filtered.length / size).ceil());

    return _ok({
      'tasks': {
        'data': [for (final t in _slice(filtered, page, size)) _taskJson(t)],
        'current_page': page,
        'last_page': totalPages,
        'per_page': size,
        'total': filtered.length,
      },
      'stats': stats,
    });
  }

  MockReply _dosageGet(int? id) {
    final task = _tasks[id];
    if (task == null) return _notFound('المهمة غير موجودة');
    return _ok(_taskJson(task));
  }

  MockReply _dosageMark(int? id, String status, Map<String, dynamic> b) {
    final task = _tasks[id];
    if (task == null) return _notFound('المهمة غير موجودة');
    task['status'] = status;
    task['completed_at'] = status == 'completed' ? mockIso(DateTime.now().toUtc()) : null;
    if (b.containsKey('notes')) task['notes'] = _s(b['notes']);
    for (final sub in (task['sub'] as List).cast<Map<String, dynamic>>()) {
      sub['status'] = status;
    }
    task['updated_at'] = mockIso(DateTime.now().toUtc());
    final message = switch (status) {
      'completed' => 'تم تسجيل الجرعة كمكتملة',
      'skipped' => 'تم تخطي الجرعة',
      _ => 'تمت إعادة الجرعة إلى قيد الانتظار',
    };
    return _ok(_taskJson(task), message: message);
  }

  ///endregion Dosage tasks

  ///region Information hub

  Map<String, dynamic> _categoryJson(Map<String, dynamic> c) {
    final count = MockSeed.articles.where((a) => a['category_id'] == c['id']).length;
    return {...c, 'articles_count': '$count', 'published_articles_count': '$count'};
  }

  Map<String, dynamic> _articleJson(Map<String, dynamic> a) {
    final category = MockSeed.categories.firstWhere((c) => c['id'] == a['category_id']);
    return {
      'id': a['id'],
      'title': a['title'],
      'slug': a['slug'],
      'content': a['content'],
      'excerpt': a['excerpt'],
      'image_url': a['image_url'],
      'is_published': true,
      'category_id': a['category_id'],
      'category': _categoryJson(category),
      'author': {'id': 1 + (a['id'] as int) % 3, 'name': a['author']},
      'views_count': 120 + (a['id'] as int) * 37,
      'created_at': a['created_at'],
      'updated_at': a['created_at'],
    };
  }

  List<Map<String, dynamic>> _articleList() {
    final list = MockSeed.articles.map(_articleJson).toList()..sort((a, b) => '${b['created_at']}'.compareTo('${a['created_at']}'));
    return list;
  }

  MockReply _categoriesGetAll() => _ok([for (final c in MockSeed.categories) _categoryJson(c)]);

  MockReply _articlesGetAll(Map<String, String> q) {
    final categoryId = _i(q['categoryId']) ?? _i(q['category_id']);
    final search = _s(q['search'])?.toLowerCase();
    final list = _articleList().where((a) {
      if (categoryId != null && categoryId != 0 && a['category_id'] != categoryId) return false;
      if (search != null) {
        final haystack = '${a['title']} ${a['excerpt']} ${a['content']}'.toLowerCase();
        if (!haystack.contains(search)) return false;
      }
      return true;
    }).toList();
    return _ok(list);
  }

  MockReply _articleGet(String? idOrSlug) {
    final key = _s(idOrSlug);
    for (final a in MockSeed.articles) {
      if ('${a['id']}' == key || a['slug'] == key) return _ok(_articleJson(a));
    }
    return _notFound('المقال غير موجود');
  }

  ///endregion Information hub
}
