import 'package:fina_points_calculator/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

/// Shown in place of a list when its data could not be loaded.
class LoadError extends StatelessWidget {
  const LoadError({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.error;

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.sentiment_dissatisfied_outlined, size: 48, color: color),
          const SizedBox(height: 16),
          Text(
            AppLocalizations.of(context)!.failedToLoadData,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16, color: color),
          ),
        ],
      ),
    );
  }
}
