import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../services/map_tiles.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'glass.dart';
import 'ui_kit.dart';

Future<void> showMapServerSheet(BuildContext context) => showAppSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const _MapServer(),
    );

class _MapServer extends StatefulWidget {
  const _MapServer();

  @override
  State<_MapServer> createState() => _MapServerState();
}

class _MapServerState extends State<_MapServer> {
  late final _field = TextEditingController(text: fit.mapServer.isEmpty ? kOsmTileUrl : fit.mapServer);
  bool _bad = false;

  @override
  void dispose() {
    _field.dispose();
    super.dispose();
  }

  void _keep(String url) {
    if (!validTileUrl(url.trim())) return setState(() => _bad = true);
    fit.setMapServer(url);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return AppSheet(children: [
      SheetTitle(t.mapServer),
      const SizedBox(height: 12),
      Text(t.mapServerHint, style: AppTheme.f(13.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.4)),
      const SizedBox(height: 12),
      TextField(
        controller: _field,
        autocorrect: false,
        keyboardType: TextInputType.url,
        minLines: 1,
        maxLines: 3,
        style: AppTheme.f(14, weight: FontWeight.w600, color: gc.text),
        decoration: InputDecoration(errorText: _bad ? t.mapServerBad : null, errorMaxLines: 4),
      ),
      const SizedBox(height: 14),
      PrimaryButton(label: t.mapServerSave, onTap: () => _keep(_field.text)),
      const SizedBox(height: 8),
      GhostButton(label: t.mapServerReset, icon: Icons.restart_alt, onTap: () => _keep(kOsmTileUrl)),
    ]);
  }
}
