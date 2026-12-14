import 'dart:io';
import 'package:fina_points_calculator/theme/theme_provider.dart';
import 'package:fina_points_calculator/utils/constants.dart';
import 'package:fina_points_calculator/utils/shared_preference_service.dart';
import 'package:fina_points_calculator/utils/junior_mode_notifier.dart';
import 'package:go_router/go_router.dart';
import 'package:fina_points_calculator/view/widget/markdown_simple_dialog.dart';
import 'package:fina_points_calculator/view/widget/warning_snackbar.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'dart:async';
import 'package:url_launcher/url_launcher.dart';
import 'package:fina_points_calculator/l10n/app_localizations.dart';
import 'package:fina_points_calculator/main.dart';

enum Language {
  en('English', 'en'),
  cs('Čeština', 'cs'),
  de('Deutsch', 'de'),
  it('Italiano', 'it'),
  pl('Polski', 'pl');

  const Language(this.value, this.code);
  final String value;
  final String code;
}

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  double containerHeight = 50.0 * Language.values.length;

  Future<void> _openLink(String link) async {
    if (!await launchUrl(Uri.parse(link))) {
      throw Exception('Could not launch $link');
    }
  }

  Future<bool> _openEmail(String email) async {
    final Uri emailLaunchUri = Uri(
      scheme: 'mailto',
      path: email,
      query: 'subject=Aqua Point report',
    );

    if (!await launchUrl(emailLaunchUri)) {
      return false;
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    double dialogWidth = MediaQuery.of(context).size.width < 800
        ? MediaQuery.of(context).size.width * 0.8
        : 600;

    bool isDarkMode =
        Provider.of<ThemeProvider>(context, listen: false).isDarkMode();
    bool isSystemColorMode =
        Provider.of<ThemeProvider>(context, listen: false).isSystemColorMode;

    String currentLanguageCode = Localizations.localeOf(context).languageCode;
    String currentLanguage = Language.values
        .firstWhere((element) => element.code == currentLanguageCode)
        .value;

    return Scaffold(
      body: Center(
        child: ListView(
          children: <Widget>[
            ListTile(
              title: Text(AppLocalizations.of(context)!.language),
              subtitle: Text(currentLanguage),
              leading: const Icon(Icons.language_outlined),
              onTap: () {
                openLanguageDialog(context);
              },
            ),
            ListTile(
              title: Text(AppLocalizations.of(context)!.colorTheme),
              leading: const Icon(Icons.color_lens_outlined),
              trailing: DropdownMenu<String>(
                menuStyle: MenuStyle(
                  shape: WidgetStatePropertyAll(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  backgroundColor: WidgetStateProperty.all(
                      Theme.of(context).colorScheme.primaryContainer),
                ),
                inputDecorationTheme: InputDecorationTheme(
                  isDense: true,
                  filled: true,
                  fillColor: Theme.of(context).colorScheme.primaryContainer,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                  constraints: BoxConstraints.tight(
                    const Size.fromHeight(42),
                  ),
                  border: const OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.all(Radius.circular(16))),
                ),
                initialSelection: isSystemColorMode
                    ? 'system'
                    : isDarkMode
                        ? 'dark'
                        : 'light',
                onSelected: (String? value) {
                  if (value == 'system') {
                    Provider.of<ThemeProvider>(context, listen: false)
                        .setSystemColorMode(true);
                  } else {
                    Provider.of<ThemeProvider>(context, listen: false)
                        .setSystemColorMode(false);
                    Provider.of<ThemeProvider>(context, listen: false)
                        .setDarkMode(value == 'dark');
                  }
                },
                dropdownMenuEntries: [
                  DropdownMenuEntry(
                      value: 'system',
                      label: AppLocalizations.of(context)!.system),
                  DropdownMenuEntry(
                    value: 'light',
                    label: AppLocalizations.of(context)!.light,
                  ),
                  DropdownMenuEntry(
                    value: 'dark',
                    label: AppLocalizations.of(context)!.dark,
                  ),
                ],
              ),
            ),
            ListTile(
              title: Text(AppLocalizations.of(context)!.juniorMode),
              leading: const Icon(Icons.child_care_outlined),
              trailing: Switch(
                value: PreferencesService.isJuniorMode(),
                onChanged: (value) {
                  JuniorModeNotifier().setJuniorMode(value);
                  setState(() {});
                },
              ),
            ),
            Divider(),
            ListTile(
              title: Text(AppLocalizations.of(context)!.pointsSeason),
              leading: const Icon(Icons.scoreboard_outlined),
              onTap: () {
                showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return MarkdownSimpleDialog(
                          dialogWidth: dialogWidth,
                          mainIcon: Icons.scoreboard_outlined,
                          title: AppLocalizations.of(context)!.pointsSeason,
                          contentText:
                              AppLocalizations.of(context)!.pointsSeasonText);
                    });
              },
            ),
            ListTile(
              title: Text(AppLocalizations.of(context)!.limits),
              leading: const Icon(Icons.timer_outlined),
              onTap: () {
                showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return MarkdownSimpleDialog(
                          dialogWidth: dialogWidth,
                          mainIcon: Icons.timer_outlined,
                          title: AppLocalizations.of(context)!.limits,
                          contentText:
                              AppLocalizations.of(context)!.limitsText);
                    });
              },
            ),
            ListTile(
              title: Text(AppLocalizations.of(context)!.tableBaseTimes),
              leading: const Icon(Icons.table_chart_outlined),
              onTap: () => context.push('/settings/base-times'),
            ),
            Divider(),
            ListTile(
                title: Text(AppLocalizations.of(context)!.rateApp),
                leading: const Icon(Icons.star_outline),
                onTap: () {
                  FirebaseAnalytics.instance.logEvent(
                    name: 'rate_app',
                    parameters: {
                      'time': DateTime.now().toString(),
                    },
                  );
                  String rateLink = Platform.isAndroid
                      ? rateAppAndroid
                      : Platform.isIOS
                          ? rateAppiOS
                          : rateAppWeb;
                  launchUrl(Uri.parse(rateLink));
                }),
            ListTile(
              title: Text(AppLocalizations.of(context)!.changelog),
              leading: const Icon(Icons.history),
              onTap: () {
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return MarkdownSimpleDialog(
                        dialogWidth: dialogWidth,
                        mainIcon: Icons.history,
                        title: AppLocalizations.of(context)!.changelog,
                        contentText: changeLogMarkdown);
                  },
                );
              },
            ),
            ListTile(
              title: Text(AppLocalizations.of(context)!.aboutApp),
              leading: const Icon(Icons.info_outline),
              onTap: () {
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return Dialog(
                      alignment: Alignment.center,
                      child: SizedBox(
                        width: dialogWidth, // 80% of screen width
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(
                                    left: 24, right: 24, top: 12, bottom: 12),
                                child: Row(
                                  children: [
                                    const Icon(Icons.info_outline),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Text(
                                        AppLocalizations.of(context)!.aboutApp,
                                        style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 20),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 24),
                                child: Column(children: [
                                  SelectableText.rich(
                                    TextSpan(
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Theme.of(context)
                                            .textTheme
                                            .bodyMedium!
                                            .color,
                                      ),
                                      children: [
                                        TextSpan(
                                          text:
                                              'Unofficial app for calculating Aqua Points (previously FINA points). This app is not affiliated with World Aquatics. Longer text were transalated by ChatGPT.',
                                        ),
                                        TextSpan(
                                          text: '\n\n',
                                        ),
                                        TextSpan(
                                          text:
                                              'If you have any questions, suggestions or see a bug please contact us using e-mail ',
                                        ),
                                        TextSpan(
                                          text: 'umimplavat@gmail.com',
                                          style: TextStyle(
                                              color: Colors.blue[700],
                                              decoration:
                                                  TextDecoration.underline),
                                          recognizer: TapGestureRecognizer()
                                            ..onTap = () async {
                                              if (!await _openEmail(
                                                      'umimplavat@gmail.com') &&
                                                  context.mounted) {
                                                showWarningSnackBar(context,
                                                    'Could not open email');
                                              }
                                            },
                                        ),
                                        TextSpan(
                                          text: '.\n\n',
                                        ),
                                        TextSpan(
                                          text: 'App is available on ',
                                        ),
                                        TextSpan(
                                          text: 'finapoints.com',
                                          style: TextStyle(
                                              color: Colors.blue[700],
                                              decoration:
                                                  TextDecoration.underline),
                                          mouseCursor: SystemMouseCursors.click,
                                          recognizer: TapGestureRecognizer()
                                            ..onTap = () => _openLink(
                                                'https://finapoints.com/'),
                                        ),
                                        const TextSpan(
                                            text:
                                                ' and on mobile devices with Android and iOS. It is written in Flutter and Dart and is open source ('),
                                        TextSpan(
                                          text: 'GitHub',
                                          style: TextStyle(
                                              color: Colors.blue[700],
                                              decoration:
                                                  TextDecoration.underline),
                                          mouseCursor: SystemMouseCursors.click,
                                          recognizer: TapGestureRecognizer()
                                            ..onTap = () => _openLink(
                                                'https://github.com/Nert53/aqua-points-calculator'),
                                        ),
                                        const TextSpan(text: ').'),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 24),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      MouseRegion(
                                        cursor: SystemMouseCursors.click,
                                        child: GestureDetector(
                                          onTap: () => _openLink(instagramUrl),
                                          child: SvgPicture.asset(
                                            'assets/icons/instagram_black.svg', // On click should redirect to an URL
                                            width: 32,
                                            height: 32,
                                            colorFilter: Theme.of(context)
                                                        .textTheme
                                                        .bodyMedium!
                                                        .color ==
                                                    null
                                                ? null
                                                : ColorFilter.mode(
                                                    Theme.of(context)
                                                        .textTheme
                                                        .bodyMedium!
                                                        .color!,
                                                    BlendMode.srcIn,
                                                  ),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 24),
                                      MouseRegion(
                                        cursor: SystemMouseCursors.click,
                                        child: GestureDetector(
                                          onTap: () => _openLink(facebookUrl),
                                          child: Image.asset(
                                            'assets/icons/facebook_secondary.png', // On click should redirect to an URL
                                            width: 32,
                                            height: 32,
                                            color: Theme.of(context)
                                                .textTheme
                                                .bodyMedium!
                                                .color,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 24),
                                      MouseRegion(
                                        cursor: SystemMouseCursors.click,
                                        child: GestureDetector(
                                          onTap: () => _openLink(websiteUrl),
                                          child: Icon(
                                            Icons
                                                .web_outlined, // On click should redirect to an URL
                                            size: 32,
                                            color: Theme.of(context)
                                                .textTheme
                                                .bodyMedium!
                                                .color,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 24),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      const Text('Author:'),
                                      Image.asset(
                                        'assets/um_logo_long.png',
                                        width: 125,
                                      ),
                                    ],
                                  ),
                                  const Text(
                                    'Creator: Vojtech Netrh',
                                  ),
                                  SizedBox(height: 8),
                                  SelectableText.rich(
                                    TextSpan(
                                      text: 'Privacy policy',
                                      style: TextStyle(
                                          color: Colors.blue[700],
                                          decoration: TextDecoration.underline),
                                      mouseCursor: SystemMouseCursors.click,
                                      recognizer: TapGestureRecognizer()
                                        ..onTap =
                                            () => _openLink(privacyPolicyUrl),
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    'Version: $appVersion',
                                  ),
                                  const SizedBox(height: 16)
                                ]),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> openLanguageDialog(BuildContext context) {
    String currentLanguageCode = Localizations.localeOf(context).languageCode;

    return showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Row(
              children: [
                Icon(Icons.language_outlined),
                SizedBox(width: 16),
                Text(AppLocalizations.of(context)!.language),
              ],
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Divider(height: 0),
                SizedBox(
                  width: 300,
                  height: containerHeight,
                  child: ListView.builder(
                      itemCount: Language.values.length,
                      itemBuilder: (context, index) {
                        return ListTile(
                          title: Text(Language.values[index].value),
                          leading: ClipRRect(
                            borderRadius: BorderRadius.circular(4),
                            child: SvgPicture.asset(
                              'assets/icons/flags/${Language.values[index].code}.svg',
                              width: 18,
                              height: 18,
                            ),
                          ),
                          trailing: Language.values[index].code ==
                                  currentLanguageCode
                              ? Icon(
                                  Icons.check_circle,
                                  color: Theme.of(context).colorScheme.primary,
                                )
                              : null,
                          onTap: () {
                            setState(() {
                              MainApp.setLocale(
                                  context, Locale(Language.values[index].code));
                              Navigator.of(context).pop();
                            });
                          },
                        );
                      }),
                ),
                Divider(height: 0),
              ],
            ),
          );
        });
  }
}
