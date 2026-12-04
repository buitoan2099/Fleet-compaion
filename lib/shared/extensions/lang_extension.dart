import 'package:fleet_companion/l10n/gen/app_localizations.dart';
import 'package:flutter/material.dart';

extension LangExtension on BuildContext {
  AppLocalizations get lang => AppLocalizations.of(this);
}
