import 'dart:math' as math;

class SkyPlace {
  const SkyPlace(this.name, this.lat, this.lon, this.offset);

  final String name;
  final double lat;
  final double lon;
  final int offset;

  static const india = SkyPlace('New Delhi', 28.6139, 77.2090, 330);
}

const _places = <(int, int, SkyPlace)>[
  (-600, 0, SkyPlace('Honolulu', 21.3, -157.9, -600)),
  (-540, 1, SkyPlace('Anchorage', 61.2, -149.9, -540)),
  (-480, 1, SkyPlace('Los Angeles', 34.1, -118.2, -480)),
  (-420, 1, SkyPlace('Denver', 39.7, -105.0, -420)),
  (-420, 0, SkyPlace('Phoenix', 33.4, -112.1, -420)),
  (-360, 1, SkyPlace('Chicago', 41.9, -87.6, -360)),
  (-360, 0, SkyPlace('Mexico City', 19.4, -99.1, -360)),
  (-300, 1, SkyPlace('New York', 40.7, -74.0, -300)),
  (-300, 0, SkyPlace('Lima', -12.0, -77.0, -300)),
  (-240, 1, SkyPlace('Halifax', 44.6, -63.6, -240)),
  (-240, 0, SkyPlace('Port of Spain', 10.7, -61.5, -240)),
  (-240, -1, SkyPlace('Santiago', -33.4, -70.7, -240)),
  (-210, 1, SkyPlace("St. John's", 47.6, -52.7, -210)),
  (-180, 0, SkyPlace('São Paulo', -23.5, -46.6, -180)),
  (0, 1, SkyPlace('London', 51.5, -0.1, 0)),
  (0, 0, SkyPlace('Accra', 5.6, -0.2, 0)),
  (60, 1, SkyPlace('Berlin', 52.5, 13.4, 60)),
  (60, 0, SkyPlace('Lagos', 6.5, 3.4, 60)),
  (120, 1, SkyPlace('Athens', 38.0, 23.7, 120)),
  (120, 0, SkyPlace('Johannesburg', -26.2, 28.0, 120)),
  (180, 0, SkyPlace('Nairobi', -1.3, 36.8, 180)),
  (210, 0, SkyPlace('Tehran', 35.7, 51.4, 210)),
  (240, 0, SkyPlace('Dubai', 25.2, 55.3, 240)),
  (300, 0, SkyPlace('Karachi', 24.9, 67.0, 300)),
  (330, 0, SkyPlace.india),
  (345, 0, SkyPlace('Kathmandu', 27.7, 85.3, 345)),
  (360, 0, SkyPlace('Dhaka', 23.8, 90.4, 360)),
  (390, 0, SkyPlace('Yangon', 16.8, 96.2, 390)),
  (420, 0, SkyPlace('Bangkok', 13.8, 100.5, 420)),
  (480, 0, SkyPlace('Singapore', 1.35, 103.8, 480)),
  (540, 0, SkyPlace('Tokyo', 35.7, 139.7, 540)),
  (570, -1, SkyPlace('Adelaide', -34.9, 138.6, 570)),
  (570, 0, SkyPlace('Darwin', -12.5, 130.8, 570)),
  (600, -1, SkyPlace('Sydney', -33.9, 151.2, 600)),
  (600, 0, SkyPlace('Brisbane', -27.5, 153.0, 600)),
  (720, -1, SkyPlace('Auckland', -36.8, 174.8, 720)),
  (720, 0, SkyPlace('Suva', -18.1, 178.4, 720)),
];

SkyPlace placeFor({required int january, required int july}) {
  final usual = math.min(january, july);
  final summer = (july - january).sign;
  for (final (offset, dst, place) in _places) {
    if (offset == usual && dst == summer) return place;
  }
  for (final (offset, _, place) in _places) {
    if (offset == usual) return place;
  }
  final lon = usual / 4;
  return SkyPlace('', 25, lon > 180 ? lon - 360 : lon, usual);
}

SkyPlace phonePlace([int? year]) {
  final y = year ?? DateTime.now().year;
  return placeFor(january: DateTime(y).timeZoneOffset.inMinutes, july: DateTime(y, 7).timeZoneOffset.inMinutes);
}

const _dayMs = Duration.millisecondsPerDay;

double _sin(double degrees) => math.sin(degrees * math.pi / 180);

double _cos(double degrees) => math.cos(degrees * math.pi / 180);

double _centuries(DateTime at) =>
    ((at.millisecondsSinceEpoch + 70000) / _dayMs + 2440587.5 - 2451545.0) / 36525;

const _moon = <(int, int, int, int, int)>[
  (0, 0, 1, 0, 6288774),
  (2, 0, -1, 0, 1274027),
  (2, 0, 0, 0, 658314),
  (0, 0, 2, 0, 213618),
  (0, 1, 0, 0, -185116),
  (0, 0, 0, 2, -114332),
  (2, 0, -2, 0, 58793),
  (2, -1, -1, 0, 57066),
  (2, 0, 1, 0, 53322),
  (2, -1, 0, 0, 45758),
  (0, 1, -1, 0, -40923),
  (1, 0, 0, 0, -34720),
  (0, 1, 1, 0, -30383),
  (2, 0, 0, -2, 15327),
  (0, 0, 1, 2, -12528),
  (0, 0, 1, -2, 10980),
  (4, 0, -1, 0, 10675),
  (0, 0, 3, 0, 10034),
  (4, 0, -2, 0, 8548),
  (2, 1, -1, 0, -7888),
  (2, 1, 0, 0, -6766),
  (1, 0, -1, 0, -5163),
  (1, 1, 0, 0, 4987),
  (2, -1, 1, 0, 4036),
  (2, 0, 2, 0, 3994),
  (4, 0, 0, 0, 3861),
  (2, 0, -3, 0, 3665),
  (0, 1, -2, 0, -2689),
  (2, 0, -1, 2, -2602),
  (2, -1, -2, 0, 2390),
  (1, 0, 1, 0, -2348),
  (2, -2, 0, 0, 2236),
  (0, 1, 2, 0, -2120),
  (0, 2, 0, 0, -2069),
  (2, -2, -1, 0, 2048),
];

double _sunMean(double t) => 280.46646 + 36000.76983 * t + 0.0003032 * t * t;

double _sunAnomaly(double t) => 357.5291092 + 35999.0502909 * t - 0.0001536 * t * t;

double sunLongitude(double t) {
  final m = _sunAnomaly(t);
  return (_sunMean(t) +
          (1.914602 - 0.004817 * t) * _sin(m) +
          (0.019993 - 0.000101 * t) * _sin(2 * m) +
          0.000289 * _sin(3 * m) -
          0.00569) %
      360;
}

double moonLongitude(double t) {
  final mean = 218.3164477 + 481267.88123421 * t - 0.0015786 * t * t;
  final d = 297.8501921 + 445267.1114034 * t - 0.0018819 * t * t;
  final m = _sunAnomaly(t);
  final a = 134.9633964 + 477198.8675055 * t + 0.0087414 * t * t;
  final f = 93.2720950 + 483202.0175233 * t - 0.0036539 * t * t;
  final e = 1 - 0.002516 * t - 0.0000074 * t * t;
  var sum = 3958 * _sin(119.75 + 131.849 * t) + 1962 * _sin(mean - f) + 318 * _sin(53.09 + 479264.290 * t);
  for (final (kd, km, ka, kf, size) in _moon) {
    sum += size * _sin(kd * d + km * m + ka * a + kf * f) * math.pow(e, km.abs());
  }
  return (mean + sum / 1000000) % 360;
}

double moonAhead(DateTime at) {
  final t = _centuries(at);
  return (moonLongitude(t) - sunLongitude(t)) % 360;
}

int tithiAt(DateTime at) => moonAhead(at) ~/ 12 + 1;

const _perDay = 12.190749;

DateTime _whenAhead(double half, DateTime near) {
  var at = near;
  for (var i = 0; i < 8; i++) {
    final off = (half - moonAhead(at) + 90) % 180 - 90;
    at = at.add(Duration(milliseconds: (off / _perDay * _dayMs).round()));
    if (off.abs() < 0.0002) break;
  }
  return at;
}

typedef Eleventh = ({DateTime start, DateTime end});

List<Eleventh> elevenths(DateTime from, DateTime to) {
  final out = <Eleventh>[];
  var near = from.toUtc();
  near = near.add(Duration(milliseconds: ((120 - moonAhead(near)) % 180 / _perDay * _dayMs).round()));
  while (true) {
    final start = _whenAhead(120, near);
    if (!start.isBefore(to)) return out;
    if (!start.isBefore(from)) out.add((start: start, end: _whenAhead(132, start.add(const Duration(hours: 24)))));
    near = start.add(const Duration(hours: 354));
  }
}

DateTime sunriseOn(DateTime day, SkyPlace place) {
  final noon = DateTime.utc(day.year, day.month, day.day, 12).subtract(Duration(minutes: place.offset));
  final t = _centuries(noon.subtract(const Duration(hours: 6)));
  final long = sunLongitude(t);
  const tilt = 23.4381;
  final south = _sin(tilt) * _sin(long);
  final decline = math.asin(south);
  final right = math.atan2(_cos(tilt) * _sin(long), _cos(long)) * 180 / math.pi;
  final equation = 4 * ((_sunMean(t) - 0.0057183 - right + 180) % 360 - 180);
  final cosine = (_sin(-0.833) - _sin(place.lat) * south) / (_cos(place.lat) * math.cos(decline));
  final half = math.acos(cosine.clamp(-1.0, 1.0)) * 180 / math.pi * 4;
  final clock = (place.lon * 4 - place.offset + 720) % 1440 - 720;
  return noon.add(Duration(seconds: ((-clock - equation - half) * 60).round()));
}

const _dawn = Duration(minutes: 96);

DateTime ekadashiDayOf(Eleventh x, SkyPlace place, {bool later = false}) {
  final around = x.start.add(Duration(minutes: place.offset));
  DateTime? last, held;
  for (var i = -2; i <= 3; i++) {
    final day = DateTime.utc(around.year, around.month, around.day + i);
    final sunrise = sunriseOn(day, place);
    if (sunrise.isBefore(x.start)) last = day;
    if (!sunrise.isBefore(x.start) && sunrise.isBefore(x.end)) held = day;
  }
  final day = held ?? last!;
  final late = later && (held == null || x.start.isAfter(sunriseOn(day, place).subtract(_dawn)));
  return DateTime(day.year, day.month, day.day + (late ? 1 : 0));
}

final _years = <(int, String, int, bool), List<DateTime>>{};

void seedEkadashis(int year, SkyPlace place, List<DateTime> days) {
  for (final later in [false, true]) {
    _years[(year, place.name, place.offset, later)] = days;
  }
}

List<DateTime> ekadashisIn(int year, {SkyPlace place = SkyPlace.india, bool later = false}) =>
    _years[(year, place.name, place.offset, later)] ??= [
      for (final x in elevenths(DateTime.utc(year - 1, 12, 27), DateTime.utc(year + 1, 1, 3)))
        if (ekadashiDayOf(x, place, later: later) case final day when day.year == year) day,
    ];
