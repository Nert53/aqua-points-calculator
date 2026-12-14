import 'dart:convert';
import 'package:fina_points_calculator/l10n/app_localizations.dart';
import 'package:fina_points_calculator/utils/locale_func.dart';
import 'package:fina_points_calculator/view/screen/calculator_screen.dart'
    show Season;
import 'package:fina_points_calculator/view/widget/limits_skeleton.dart';
import 'package:fina_points_calculator/view/widget/load_error.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

/// List of all seasons that have a table of base times.
/// Route: /settings/base-times
class BaseTimesSeasonsScreen extends StatelessWidget {
  const BaseTimesSeasonsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Material(
      child: ListView.separated(
        itemCount: Season.values.length,
        separatorBuilder: (context, index) => const Divider(height: 0),
        itemBuilder: (context, index) {
          final season = Season.values[index];
          return ListTile(
            title: Text('${loc.season} ${season.name}'),
            trailing: Icon(Icons.chevron_right),
            onTap: () => context.push('/settings/base-times/${season.value}'),
          );
        },
      ),
    );
  }
}

enum _BaseCourse {
  lcm,
  scm;

  String label(AppLocalizations loc) =>
      this == _BaseCourse.lcm ? loc.lcm : loc.scm;
}

/// One row of the table: the same discipline for men (left) and women (right),
/// or a mixed relay.
class _BaseTimeRow {
  final String distance;
  final String stroke;
  final String menTime;
  final String womenTime;
  final bool isMixed;

  const _BaseTimeRow(
      this.distance, this.stroke, this.menTime, this.womenTime, this.isMixed);
}

/// Base times of one season, men on the left and women on the right.
/// Route: /settings/base-times/:season
class BaseTimesScreen extends StatefulWidget {
  final Season season;

  const BaseTimesScreen({super.key, required this.season});

  @override
  State<BaseTimesScreen> createState() => _BaseTimesScreenState();
}

class _BaseTimesScreenState extends State<BaseTimesScreen> {
  _BaseCourse _course = _BaseCourse.lcm;
  late Future<List<_BaseTimeRow>> _rows;

  @override
  void initState() {
    super.initState();
    _rows = _loadRows();
  }

  /// Loads one file and returns event -> time, e.g. "4x100m Freestyle" ->
  /// "3:08.24". Tied records appear twice, so only the first one is kept.
  Future<Map<String, String>> _loadFile(String gender) async {
    final path =
        'assets/table_base_times/${widget.season.value}/${gender}_${_course.name}.json';
    final data = json.decode(await rootBundle.loadString(path)) as List;
    final times = <String, String>{};
    for (final entry in data.cast<Map<String, dynamic>>()) {
      final parts = (entry['Event'] as String).split(' ');
      final key = '${parts[1]} ${parts[2]}';
      final time =
          (entry['Time'] as String).replaceFirst(RegExp(r'^0(?=\d:)'), '');
      times.putIfAbsent(key, () => time);
    }
    return times;
  }

  _BaseTimeRow _row(String key, String men, String women, bool isMixed) {
    final parts = key.split(' ');
    return _BaseTimeRow(parts[0].replaceAll('m', ' m'), parts[1].toLowerCase(),
        men, women, isMixed);
  }

  Future<List<_BaseTimeRow>> _loadRows() async {
    final men = await _loadFile('men');
    final women = await _loadFile('women');
    final mixed = await _loadFile('mixed');

    final rows = <_BaseTimeRow>[];
    for (final key in men.keys) {
      rows.add(_row(key, men[key]!, women[key] ?? '-', false));
    }
    for (final key in women.keys.where((k) => !men.containsKey(k))) {
      rows.add(_row(key, '-', women[key]!, false));
    }
    for (final key in mixed.keys) {
      rows.add(_row(key, mixed[key]!, mixed[key]!, true));
    }
    return rows;
  }

  void _selectCourse(_BaseCourse course) {
    setState(() {
      _course = course;
      _rows = _loadRows();
    });
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    const bold = TextStyle(fontWeight: FontWeight.bold);

    return Material(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(height: 8),
          SizedBox(
            height: 40,
            child: ListView(
              scrollDirection: Axis.horizontal,
              shrinkWrap: true,
              padding: const EdgeInsets.symmetric(horizontal: 10.0),
              children: [
                for (final course in _BaseCourse.values)
                  Padding(
                    padding: const EdgeInsets.only(right: 6.0),
                    child: ChoiceChip(
                      label: Text(course.label(loc)),
                      side: BorderSide(
                        color: _course == course
                            ? Theme.of(context).colorScheme.primary
                            : Colors.grey,
                      ),
                      selected: _course == course,
                      onSelected: (_) => _selectCourse(course),
                    ),
                  ),
              ],
            ),
          ),
          const Divider(thickness: 2),
          Row(children: [
            Expanded(child: Center(child: Text(loc.men, style: bold))),
            Expanded(child: Center(child: Text(loc.discipline, style: bold))),
            Expanded(child: Center(child: Text(loc.women, style: bold))),
          ]),
          const SizedBox(height: 8),
          const Divider(height: 0),
          Expanded(
            child: FutureBuilder<List<_BaseTimeRow>>(
              future: _rows,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const LimitsSkeleton();
                }
                if (snapshot.hasError || !snapshot.hasData) {
                  debugPrint('Failed to load base times: ${snapshot.error}');
                  return const LoadError();
                }

                final rows = snapshot.data!;
                return ListView.separated(
                  itemCount: rows.length,
                  separatorBuilder: (context, index) =>
                      const Divider(height: 0),
                  itemBuilder: (context, index) {
                    final row = rows[index];
                    final discipline =
                        '${row.distance} ${getLocalizedStroke(context, row.stroke)}'
                        '${row.isMixed ? ' ${loc.mixed}' : ''}';
                    return SizedBox(
                      height: 60,
                      child: Row(
                        children: [
                          Expanded(
                            flex: 3,
                            child:
                                Center(child: Text(row.menTime, style: bold)),
                          ),
                          Expanded(
                            flex: 5,
                            child: Center(
                              child: Text(
                                discipline,
                                textAlign: TextAlign.center,
                                style: const TextStyle(fontSize: 16),
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 3,
                            child:
                                Center(child: Text(row.womenTime, style: bold)),
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
