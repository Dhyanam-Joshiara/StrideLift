import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';

enum RunPermission { granted, denied, blocked, serviceOff, approximate }

class RunFix {
  const RunFix(this.lat, this.lon, this.time, {this.accuracy = 0, this.altitude, this.speed});

  final double lat;
  final double lon;
  final DateTime time;
  final double accuracy;
  final double? altitude;
  final double? speed;
}

abstract class RunSource {
  Future<RunPermission> ensurePermission();
  Stream<RunFix> watch({required String title, required String text});
}

class GpsRunSource implements RunSource {
  const GpsRunSource();

  @override
  Future<RunPermission> ensurePermission() async {
    if (kIsWeb) return RunPermission.blocked;
    if (!await Geolocator.isLocationServiceEnabled()) return RunPermission.serviceOff;
    var p = await Geolocator.checkPermission();
    if (p == LocationPermission.denied) p = await Geolocator.requestPermission();
    return switch (p) {
      LocationPermission.always || LocationPermission.whileInUse =>
        await _precise() ? RunPermission.granted : RunPermission.approximate,
      LocationPermission.deniedForever => RunPermission.blocked,
      _ => RunPermission.denied,
    };
  }

  static Future<bool> _precise() async {
    try {
      return await Geolocator.getLocationAccuracy() != LocationAccuracyStatus.reduced;
    } catch (_) {
      return true;
    }
  }

  static LocationSettings settings({required String title, required String text}) => switch (defaultTargetPlatform) {
        TargetPlatform.android => AndroidSettings(
            accuracy: LocationAccuracy.best,
            distanceFilter: 0,
            intervalDuration: const Duration(seconds: 1),
            foregroundNotificationConfig: ForegroundNotificationConfig(
              notificationTitle: title,
              notificationText: text,
              notificationIcon: const AndroidResource(name: 'ic_stat_gymmane'),
              enableWakeLock: true,
              setOngoing: true,
            ),
          ),
        TargetPlatform.iOS => AppleSettings(
            accuracy: LocationAccuracy.best,
            activityType: ActivityType.fitness,
            pauseLocationUpdatesAutomatically: false,
          ),
        _ => const LocationSettings(accuracy: LocationAccuracy.best),
      };

  @override
  Stream<RunFix> watch({required String title, required String text}) =>
      Geolocator.getPositionStream(locationSettings: settings(title: title, text: text)).map((p) => RunFix(
            p.latitude,
            p.longitude,
            p.timestamp.toLocal(),
            accuracy: p.accuracy,
            speed: p.speed > 0 || p.speedAccuracy > 0 ? p.speed : null,
            altitude: p.altitudeAccuracy > 0 && p.altitudeAccuracy < 30 ? p.altitude : null,
          ));
}
