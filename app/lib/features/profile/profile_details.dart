import 'package:material_ui/material_ui.dart';

import '../../core/app_data.dart';
import '../../core/app_language.dart';
import '../../core/strings.dart';
import '../../core/theme.dart';
import '../../dataconnect_generated/sahakara.dart' as dc;

/// Read-only rows showing someone's profile to the other side of a join
/// request: the maid's to an owner, or the owner's and house's to a maid.
/// Rows with nothing to show are left out.
class ProfileDetails extends StatelessWidget {
  final AppLanguage lang;
  final String? name;
  final List<dc.EnumValue<dc.AppLanguage>>? spokenLanguages;
  final List<dc.EnumValue<dc.TaskCategory>>? workCategories;
  final List<dc.EnumValue<dc.MaidWorkArrangement>>? workArrangements;
  final List<String>? preferredAreas;
  final String? area;
  final String? profilePhoto;

  const ProfileDetails({
    super.key,
    required this.lang,
    this.name,
    this.spokenLanguages,
    this.workCategories,
    this.workArrangements,
    this.preferredAreas,
    this.area,
    this.profilePhoto,
  });

  @override
  Widget build(BuildContext context) {
    final languages = [
      for (final l in AppLanguage.values)
        if (spokenLanguages?.any((s) => s.stringValue == l.name) == true)
          l.label,
    ];
    final categories = [
      for (final c in AppData.maidWorkCategories)
        if (workCategories?.any((w) => w.stringValue == c.name) == true)
          Strings.of('workCategory_${c.name}', lang),
    ];
    final arrangements = [
      for (final arrangement in dc.MaidWorkArrangement.values)
        if (workArrangements
                ?.any((item) => item.stringValue == arrangement.name) ==
            true)
          Strings.of('workArrangement_${arrangement.name}', lang),
    ];
    final rows = [
      if (name?.isNotEmpty == true)
        _row(Icons.person_outline, Strings.of('name', lang), name!),
      if (area?.isNotEmpty == true)
        _row(Icons.place_outlined, Strings.of('houseArea', lang), area!),
      if (preferredAreas?.isNotEmpty == true)
        _row(
          Icons.map_outlined,
          Strings.of('preferredAreas', lang),
          preferredAreas!.join(', '),
        ),
      if (categories.isNotEmpty)
        _row(
          Icons.work_outline,
          Strings.of('workCategories', lang),
          categories.join(', '),
        ),
      if (arrangements.isNotEmpty)
        _row(
          Icons.schedule_outlined,
          Strings.of('workArrangements', lang),
          arrangements.join(', '),
        ),
      if (languages.isNotEmpty)
        _row(
          Icons.translate,
          Strings.of('languagesSpoken', lang),
          languages.join(', '),
        ),
    ];
    if (rows.isEmpty) {
      return Text(
        Strings.of('profileEmpty', lang),
        style: const TextStyle(color: mutedText),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (profilePhoto?.isNotEmpty == true) ...[
          Center(
            child: CircleAvatar(
              radius: 40,
              backgroundImage: NetworkImage(profilePhoto!),
            ),
          ),
          const SizedBox(height: 12),
        ],
        ...rows,
      ],
    );
  }

  Widget _row(IconData icon, String label, String value) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 20, color: mutedText),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: const TextStyle(color: mutedText, fontSize: 12),
                  ),
                  Text(value),
                ],
              ),
            ),
          ],
        ),
      );
}
