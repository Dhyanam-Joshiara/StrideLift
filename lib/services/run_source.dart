import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';

enum RunPermission { granted, denied, blocked, serviceOff }

class RunFix {
  const RunFix(this.lat, this.lon, this.time, {this.accuracy = 0, this.altitude});

  final double lat;
  final double lon;
  final DateTime time;
  final double accuracy;
  final double? altitude;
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
      LocationPermission.always || LocationPermission.whileInUse => RunPermission.granted,
      LocationPermission.deniedForever => RunPermission.blocked,
      _ => RunPermission.denied,
    };
  }

  static LocationSettings settings({required String title, required String text}) => switch (defaultTargetPlatform) {
        TargetPlatform.android => AndroidSettings(
            accuracy: LocationAccuracy.best,
            distanceFilter: 0,
            intervalDuration: const Duration(seconds: 1),
            foregroundNotificationConfig: ForegroundNotificationConfig(
              notificationTitle: title,
              notificationText: text,
              notificationIcon: const AndroidResource(name: 'ic_launcher', defType: 'mipmap'),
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
            altitude: p.altitudeAccuracy > 0 && p.altitudeAccuracy < 30 ? p.altitude : null,
          ));
}
