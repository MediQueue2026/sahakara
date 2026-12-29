// The one place that still needs the old Material library: see [LegacyMaterial].
// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart' as legacy;
import 'package:material_ui/material_ui.dart';

/// Hosts a widget from a package that still uses `package:flutter/material.dart`
/// (e.g. table_calendar) inside this app, which uses `package:material_ui`.
///
/// The bridge passes on our theme and localizations; the transparent legacy
/// [legacy.Material] gives the package's ink wells the ancestor they require.
/// Remove this once those packages have moved to `material_ui`.
class LegacyMaterial extends StatelessWidget {
  final Widget child;

  const LegacyMaterial({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return MaterialUiCompatibilityBridge(
      child: legacy.Material(
        type: legacy.MaterialType.transparency,
        child: child,
      ),
    );
  }
}
