import 'package:fleet_companion/features/settings/presentation/widgets/security_section.dart';
import 'package:fleet_companion/shared/extensions/extensions.dart';
import 'package:fleet_companion/shared/preferences/bloc/app_cubit.dart';
import 'package:fleet_companion/shared/preferences/bloc/app_state.dart';
import 'package:fleet_companion/shared/ui/widgets/section_title.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final lang = context.lang;
    final cubit = context.read<AppCubit>();
    return Scaffold(
      appBar: AppBar(title: Text(lang.navSettings)),
      body: BlocBuilder<AppCubit, AppState>(
        builder: (context, state) => ListView(
          padding: const EdgeInsets.all(20),
          children: [
            SectionTitle(lang.appearance),
            SegmentedButton<ThemeMode>(
              segments: [
                ButtonSegment(
                  value: ThemeMode.system,
                  label: Text(lang.themeSystem),
                ),
                ButtonSegment(
                  value: ThemeMode.light,
                  label: Text(lang.themeLight),
                ),
                ButtonSegment(
                  value: ThemeMode.dark,
                  label: Text(lang.themeDark),
                ),
              ],
              selected: {state.themeMode},
              onSelectionChanged: (v) => cubit.setThemeMode(v.first),
            ),
            const SizedBox(height: 24),
            SectionTitle(lang.language),
            SegmentedButton<String>(
              segments: [
                ButtonSegment(
                  value: 'system',
                  label: Text(lang.languageSystem),
                ),
                // Tên ngôn ngữ viết bằng chính ngôn ngữ đó (quy ước chung) → cố ý không dịch.
                const ButtonSegment(value: 'vi', label: Text('Tiếng Việt')),
                const ButtonSegment(value: 'en', label: Text('English')),
              ],
              selected: {state.locale?.languageCode ?? 'system'},
              onSelectionChanged: (v) =>
                  cubit.setLocale(v.first == 'system' ? null : Locale(v.first)),
            ),
            const SizedBox(height: 24),
            const SecuritySection(),
          ],
        ),
      ),
    );
  }
}
