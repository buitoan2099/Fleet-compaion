import 'dart:async';

import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/features/incident/bloc/incident_report_cubit.dart';
import 'package:fleet_companion/features/incident/widgets/attachment_tile.dart';
import 'package:fleet_companion/features/incident/widgets/evidence_detail_sheet.dart';
import 'package:fleet_companion/features/incident/widgets/incident_header.dart';
import 'package:fleet_companion/modules/evidence/evidence.dart';
import 'package:fleet_companion/shared/error/failure_message.dart';
import 'package:fleet_companion/shared/extensions/extensions.dart';
import 'package:fleet_companion/shared/theme/app_dimens.dart';
import 'package:fleet_companion/shared/theme/tone.dart';
import 'package:fleet_companion/shared/ui/base/app_assets.dart';
import 'package:fleet_companion/shared/ui/base/app_icon.dart';
import 'package:fleet_companion/shared/ui/widgets/app_text_field.dart';
import 'package:fleet_companion/shared/ui/widgets/app_toast.dart';
import 'package:fleet_companion/shared/ui/widgets/icon_square_button.dart';
import 'package:fleet_companion/shared/ui/widgets/section_title.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// Màn 12 · Ghi nhận sự cố – toàn màn (ngoài khung tab). Chụp / quay → file
/// hiện ngay (đang kiểm), tải ở nền qua bộ đồng bộ; rời màn không dừng tải.
class IncidentReportPage extends StatelessWidget {
  const IncidentReportPage({super.key});

  @override
  Widget build(BuildContext context) {
    final lang = context.lang;
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<IncidentReportCubit, IncidentReportState>(
          buildWhen: (prev, next) =>
              prev.incidentId != next.incidentId ||
              prev.openFailure != next.openFailure,
          builder: (context, state) {
            if (state.openFailure case final failure?) {
              return _Message(text: failure.message(context));
            }
            if (state.incidentId == null) {
              return const Center(child: CircularProgressIndicator());
            }
            return CustomScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              slivers: [
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.xl,
                    AppSpacing.md,
                    AppSpacing.xl,
                    0,
                  ),
                  sliver: SliverList.list(
                    children: [
                      _TopBar(title: lang.incidentTitle),
                      const SizedBox(height: AppSpacing.lg),
                      const _Header(),
                      const SizedBox(height: AppSpacing.lg),
                      const _NoteField(),
                      const SizedBox(height: AppSpacing.lg),
                      const _CaptureButtons(),
                      const SizedBox(height: AppSpacing.lg),
                      const _ListTitle(),
                      const SizedBox(height: AppSpacing.sm),
                    ],
                  ),
                ),
                const _EvidenceList(),
                const SliverToBoxAdapter(
                  child: SizedBox(height: AppSpacing.xxl),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconSquareButton(
          icon: AppIcons.chevronLeft,
          tooltip: context.lang.commonBack,
          onPressed: () => context.pop(),
        ),
        Expanded(
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: context.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(width: 40),
      ],
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return BlocSelector<IncidentReportCubit, IncidentReportState, Incident?>(
      selector: (s) => s.incident,
      builder: (context, incident) => incident == null
          ? const SizedBox(height: 72)
          : IncidentHeader(incident: incident),
    );
  }
}

/// Lưu khi mất focus (và khi rời màn – `IncidentReportCubit.close`).
class _NoteField extends StatelessWidget {
  const _NoteField();

  @override
  Widget build(BuildContext context) {
    final lang = context.lang;
    final cubit = context.read<IncidentReportCubit>();
    return BlocBuilder<IncidentReportCubit, IncidentReportState>(
      // Chỉ cần giá trị ban đầu (lúc sự cố vừa đọc xong); sau đó ô tự giữ chữ.
      buildWhen: (prev, next) =>
          (prev.incident == null) != (next.incident == null),
      builder: (context, state) => Focus(
        onFocusChange: (focused) {
          if (!focused) unawaited(cubit.saveNote());
        },
        child: AppTextField(
          key: ValueKey(state.incident == null),
          label: lang.incidentNoteLabel,
          hint: lang.incidentNoteHint,
          initialValue: state.incident?.note,
          onChanged: (v) => cubit.draftNote = v,
          textInputAction: TextInputAction.done,
        ),
      ),
    );
  }
}

class _CaptureButtons extends StatelessWidget {
  const _CaptureButtons();

  Future<void> _capture(BuildContext context, EvidenceKind kind) async {
    final result = await context.read<IncidentReportCubit>().capture(kind);
    if (!context.mounted) return;
    if (result case Err(:final failure)) {
      AppToast.show(context, title: failure.message(context), tone: Tone.error);
    }
  }

  @override
  Widget build(BuildContext context) {
    final lang = context.lang;
    final color = context.appColors.text;
    return BlocSelector<IncidentReportCubit, IncidentReportState, bool>(
      selector: (s) => s.capturing,
      builder: (context, capturing) {
        Widget button(String icon, String label, EvidenceKind kind) => Expanded(
          child: OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              minimumSize: const Size.fromHeight(48),
            ),
            onPressed: capturing
                ? null
                : () => unawaited(_capture(context, kind)),
            icon: AppIcon(icon, size: 20, color: color),
            label: Text(label),
          ),
        );
        return Row(
          spacing: AppSpacing.md,
          children: [
            button(AppIcons.camera, lang.incidentTakePhoto, EvidenceKind.photo),
            button(
              AppIcons.video,
              lang.incidentRecordVideo,
              EvidenceKind.video,
            ),
          ],
        );
      },
    );
  }
}

class _ListTitle extends StatelessWidget {
  const _ListTitle();

  @override
  Widget build(BuildContext context) {
    final lang = context.lang;
    final colors = context.appColors;
    return BlocSelector<IncidentReportCubit, IncidentReportState, (int, int)>(
      selector: (s) => (s.evidence.length, s.verifiedCount),
      builder: (context, counts) => Row(
        children: [
          SectionTitle(lang.incidentEvidenceCount(counts.$1)),
          const Spacer(),
          if (counts.$1 > 0)
            Text(
              lang.incidentVerifiedCount(counts.$2, counts.$1),
              style: context.textTheme.bodySmall?.copyWith(
                color: colors.textMuted,
              ),
            ),
        ],
      ),
    );
  }
}

class _EvidenceList extends StatelessWidget {
  const _EvidenceList();

  @override
  Widget build(BuildContext context) {
    return BlocSelector<
      IncidentReportCubit,
      IncidentReportState,
      List<Evidence>
    >(
      selector: (s) => s.evidence,
      builder: (context, evidence) {
        if (evidence.isEmpty) {
          return SliverToBoxAdapter(
            child: _Message(text: context.lang.incidentEmpty),
          );
        }
        return SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
          sliver: SliverList.separated(
            itemCount: evidence.length,
            separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
            itemBuilder: (context, i) {
              final e = evidence[i];
              return AttachmentTile(
                key: ValueKey(e.id),
                evidence: e,
                onTap: () => unawaited(EvidenceDetailSheet.show(context, e.id)),
              );
            },
          ),
        );
      },
    );
  }
}

class _Message extends StatelessWidget {
  const _Message({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(AppSpacing.xxl),
    child: Text(
      text,
      textAlign: TextAlign.center,
      style: context.textTheme.bodyMedium?.copyWith(
        color: context.appColors.textMuted,
      ),
    ),
  );
}
