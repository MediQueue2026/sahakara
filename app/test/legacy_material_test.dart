import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sahakara/core/legacy_material.dart';
import 'package:sahakara/core/theme.dart';
import 'package:table_calendar/table_calendar.dart';

void main() {
  testWidgets('calendar arrows work inside the material_ui app',
      (tester) async {
    DateTime? shown;
    await tester.pumpWidget(MaterialApp(
      theme: appTheme,
      home: Scaffold(
        body: Card(
          child: LegacyMaterial(
            child: TableCalendar(
              firstDay: DateTime.utc(2026),
              lastDay: DateTime.utc(2026, 12, 31),
              focusedDay: DateTime.utc(2026, 6, 15),
              onPageChanged: (day) => shown = day,
            ),
          ),
        ),
      ),
    ));
    expect(tester.takeException(), isNull);

    await tester.tap(find.byIcon(Icons.chevron_right));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(shown?.month, 7);
  });
}
