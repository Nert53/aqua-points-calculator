import 'dart:async';
import 'dart:convert';
import 'package:fina_points_calculator/model/limit_model.dart';
import 'package:fina_points_calculator/utils/locale_func.dart';
import 'package:fina_points_calculator/utils/points_func.dart';
import 'package:fina_points_calculator/view/widget/limits_skeleton.dart';
import 'package:fina_points_calculator/view/widget/load_error.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:fina_points_calculator/l10n/app_localizations.dart';
import 'package:fina_points_calculator/utils/shared_preference_service.dart';
import 'package:fina_points_calculator/utils/junior_mode_notifier.dart';

enum Competition {
  beijing2026("Beijing '26", 2026, 'scm', 'worlds', false, 'Beijing'),
  budapest2027("Budapest '27", 2027, 'lcm', 'worlds', false, 'Budapest'),
  chungcheong2027(
      "Chungcheong '27", 2027, 'lcm', 'universiade', false, 'Chungcheong'),
  istanbul2027("Istanbul '27", 2027, 'lcm', 'europeansu23', true, 'Istanbul'),
  lignano2027("Lignano '27", 2027, 'lcm', 'eyof', true, 'Lignano'),
  bjelovar2027("Bjelovar '27", 2027, 'lcm', 'europeans', true, 'Bjelovar'),
  juniorWorlds2027("Junior Worlds '27", 2027, 'lcm', 'worlds', true, 'Oeiras'),
  olympics2028("Olympics '28", 2028, 'lcm', 'olympics', false, 'Los Angeles');

  const Competition(this.displayName, this.year, this.course, this.type,
      this.isJunior, this.city);
  final String displayName;
  final int year;
  final String course;
  final String type;
  final bool isJunior;
  final String city;
}

class LimitsScreen extends StatefulWidget {
  const LimitsScreen({super.key});

  @override
  State<LimitsScreen> createState() => _LimitsScreenState();
}

class _LimitsScreenState extends State<LimitsScreen> {
  Competition selectedCompetition = Competition.values.first;
  // Track which limit is currently being long pressed
  int? currentlyLongPressed;
  bool displayNewFeatureBanner = false;
  late JuniorModeNotifier _juniorModeNotifier;

  List<Competition> _availableCompetitions() {
    bool junior = false;
    try {
      junior = PreferencesService.isJuniorMode();
    } catch (_) {
      junior = false;
    }

    if (junior) {
      return Competition.values
          .where((c) => c.isJunior || c.type == 'olympics')
          .toList();
    } else {
      return Competition.values.where((c) => !c.isJunior).toList();
    }
  }

  @override
  void initState() {
    _juniorModeNotifier = JuniorModeNotifier();
    _juniorModeNotifier.addListener(_onJuniorModeChanged);
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final available = _availableCompetitions();
      setState(() {
        selectedCompetition = available.first;
      });

      if (PreferencesService.isJuniorMode() &&
          selectedCompetition.type != 'olympics') {
        _getLimits(
            'assets/limit_times/juniors/${selectedCompetition.type}_${selectedCompetition.course}_${selectedCompetition.year}.json');
      } else {
        _getLimits(
            'assets/limit_times/${selectedCompetition.type}_${selectedCompetition.course}_${selectedCompetition.year}.json');
      }
    });
  }

  Future<List<List<Limit>>> _getLimits(String path) async {
    List<Limit> limits =
        (json.decode(await rootBundle.loadString(path)) as List)
            .map((limit) => Limit.fromJson(limit))
            .toList();

    var womenLimits = limits
        .where(
          (l) => l.gender == 'women',
        )
        .toList();

    var menLimits = limits
        .where(
          (l) => l.gender == 'men',
        )
        .toList();

    var mixedLimits = limits
        .where(
          (l) => l.gender == 'mixed',
        )
        .toList();

    // Calculate points for each limit
    for (var limit in limits) {
      limit.pointsA = await calculatePoints(limit.timeA, limit.gender,
          selectedCompetition.course, limit.eventDistance, limit.eventStroke);
      limit.pointsB = await calculatePoints(limit.timeB, limit.gender,
          selectedCompetition.course, limit.eventDistance, limit.eventStroke);
    }

    // individual disciplines + one gender realys
    List<List<Limit>> separetedLimits = [];
    for (int i = 0; i < womenLimits.length; i++) {
      separetedLimits.add([menLimits[i], womenLimits[i]]);
    }

    // mixed relays
    for (int i = 0; i < mixedLimits.length; i++) {
      separetedLimits.add([mixedLimits[i], mixedLimits[i]]);
    }

    return separetedLimits;
  }

  void _onJuniorModeChanged() {
    setState(() {
      final available = _availableCompetitions();
      selectedCompetition = available.first;
      currentlyLongPressed = null;
      if (PreferencesService.isJuniorMode() &&
          selectedCompetition.type != 'olympics') {
        _getLimits(
            'assets/limit_times/juniors/${selectedCompetition.type}_${selectedCompetition.course}_${selectedCompetition.year}.json');
      } else {
        _getLimits(
            'assets/limit_times/${selectedCompetition.type}_${selectedCompetition.course}_${selectedCompetition.year}.json');
      }
    });
  }

  void _changeCompetition(Competition competition) {
    setState(() {
      selectedCompetition = competition;
      currentlyLongPressed = null;
      if (PreferencesService.isJuniorMode() &&
          selectedCompetition.type != 'olympics') {
        _getLimits(
            'assets/limit_times/juniors/${selectedCompetition.type}_${selectedCompetition.course}_${selectedCompetition.year}.json');
      } else {
        _getLimits(
            'assets/limit_times/${selectedCompetition.type}_${selectedCompetition.course}_${selectedCompetition.year}.json');
      }
    });
  }

  @override
  void dispose() {
    _juniorModeNotifier.removeListener(_onJuniorModeChanged);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final availableCompetitions = _availableCompetitions();

    return Column(
      children: [
        SizedBox(
          height: 8,
        ),
        SizedBox(
          height: 48,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            itemCount: availableCompetitions.length,
            itemBuilder: (context, index) {
              final comp = availableCompetitions[index];
              String localizedCity = getLocalizedCity(context, comp.city);
              if (comp.displayName.contains('Olympics')) {
                localizedCity = getLocalizedCity(context, 'olympics');
              }

              return Padding(
                padding: const EdgeInsets.only(right: 6.0),
                child: ChoiceChip(
                  label: Text(
                      "$localizedCity '${comp.year.toString().substring(2)}"),
                  side: BorderSide(
                    color: selectedCompetition == comp
                        ? Theme.of(context).colorScheme.primary
                        : Colors.grey,
                  ),
                  selected: selectedCompetition == comp,
                  onSelected: (bool selected) {
                    setState(() {
                      _changeCompetition(comp);
                    });
                  },
                ),
              );
            },
          ),
        ),
        Divider(
          thickness: 2,
        ),
        Row(children: [
          Expanded(
            child: Center(
                child: Text(AppLocalizations.of(context)!.men,
                    style: TextStyle(fontWeight: FontWeight.bold))),
          ),
          Expanded(
            child: Center(
              child: Text(
                AppLocalizations.of(context)!.discipline,
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
          Expanded(
            child: Center(
              child: Text(
                AppLocalizations.of(context)!.women,
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ]),
        SizedBox(
          height: 8,
        ),
        Divider(
          height: 0,
        ),
        Expanded(
          child: FutureBuilder(
              future: PreferencesService.isJuniorMode() &&
                      selectedCompetition.type != 'olympics'
                  ? _getLimits(
                      'assets/limit_times/juniors/${selectedCompetition.type}_${selectedCompetition.course}_${selectedCompetition.year}.json')
                  : _getLimits(
                      'assets/limit_times/${selectedCompetition.type}_${selectedCompetition.course}_${selectedCompetition.year}.json'),
              builder: (context, model) {
                if (model.connectionState == ConnectionState.waiting) {
                  return LimitsSkeleton();
                } else if (model.hasError || !model.hasData) {
                  debugPrint('Failed to load limits: ${model.error}');
                  return const LoadError();
                } else {
                  return ListView.separated(
                    itemCount: model.data!.length,
                    separatorBuilder: (context, index) => Divider(
                      height: 0,
                    ),
                    itemBuilder: (context, index) {
                      List<Limit> currentLimit = model.data![index];
                      String discipline =
                          '${currentLimit[0].eventDistance} ${getLocalizedStroke(context, currentLimit[0].eventStroke)}';
                      Limit menLimit = currentLimit[0];
                      Limit womenLimit = currentLimit[1];

                      return LimitRow(
                        index: index,
                        menLimit: menLimit,
                        womenLimit: womenLimit,
                        discipline: discipline,
                        isMixed: false,
                      );
                    },
                  );
                }
              }),
        ),
      ],
    );
  }
}

class LimitRow extends StatefulWidget {
  final int index;
  final Limit menLimit;
  final Limit womenLimit;
  final String discipline;
  final bool isMixed;

  const LimitRow({
    super.key,
    required this.index,
    required this.menLimit,
    required this.womenLimit,
    required this.discipline,
    required this.isMixed,
  });

  @override
  State<LimitRow> createState() => _LimitRowState();
}

class _LimitRowState extends State<LimitRow> {
  bool _highlighted = false;

  void _onLongPressStart(LongPressStartDetails _) {
    setState(() {
      _highlighted = true;
    });
  }

  void _onLongPressEnd(LongPressEndDetails _) {
    setState(() {
      _highlighted = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final men = widget.menLimit;
    final women = widget.womenLimit;

    return GestureDetector(
      onLongPressStart: _onLongPressStart,
      onLongPressEnd: _onLongPressEnd,
      behavior: HitTestBehavior.opaque, // tap will react in padding area
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeOutCubic,
        transform: Matrix4.identity()
          ..setEntry(3, 2, 0.001) // perspective
          ..rotateX(_highlighted ? -0.2 : 0.0)
          ..scaleByDouble(
            _highlighted ? 1.1 : 1.0,
            _highlighted ? 1.1 : 1.0,
            _highlighted ? 1.1 : 1.0,
            1.0,
          ),
        transformAlignment: Alignment.center,
        height: 80,
        child: Row(
          children: [
            Expanded(
              flex: 3,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    _highlighted ? "${men.pointsA}" : men.timeA.toString(),
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  if (men.timeB.isNotEmpty)
                    Text(
                        _highlighted ? "${men.pointsB}" : men.timeB.toString()),
                ],
              ),
            ),
            Expanded(
              flex: 5,
              child: Center(
                child: Text(
                  widget.isMixed
                      ? '${widget.discipline} ${AppLocalizations.of(context)!.mixed}'
                      : widget.discipline,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 16),
                ),
              ),
            ),
            Expanded(
              flex: 3,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    _highlighted ? "${women.pointsA}" : women.timeA.toString(),
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  if (women.timeB.isNotEmpty)
                    Text(_highlighted
                        ? "${women.pointsB}"
                        : women.timeB.toString()),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
