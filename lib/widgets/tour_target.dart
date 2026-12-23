import 'package:flutter/widgets.dart';

class TourTarget extends StatefulWidget {
  const TourTarget(this.id, {super.key, required this.child});

  final String id;
  final Widget child;

  static final _mounted = <_TourTargetState>[];

  static BuildContext? find(String id) {
    for (final s in _mounted.reversed) {
      if (s.mounted && s.widget.id == id) return s.context;
    }
    return null;
  }

  @override
  State<TourTarget> createState() => _TourTargetState();
}

class _TourTargetState extends State<TourTarget> {
  @override
  void initState() {
    super.initState();
    TourTarget._mounted.add(this);
  }

  @override
  void dispose() {
    TourTarget._mounted.remove(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
