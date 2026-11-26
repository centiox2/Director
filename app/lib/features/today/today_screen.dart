import 'package:flutter/material.dart';

import '../../core/theme/tokens.dart';
import '../../core/util/money.dart';
import '../../shared/widgets/dir_card.dart';
import '../../shared/widgets/kpi_card.dart';
import 'cash_flow_chart.dart';
import 'today_mock.dart';

Color _tone(DirectorTokens t, Tone tone) => switch (tone) {
      Tone.success => t.success,
      Tone.muted => t.muted,
      Tone.warning => t.warning,
      Tone.accent => t.accent,
      Tone.danger => t.danger,
    };

class TodayScreen extends StatelessWidget {
  const TodayScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: Space.xl, vertical: Space.lg),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (var i = 0; i < kpis.length; i++) ...[
                if (i > 0) const SizedBox(width: Space.md),
                Expanded(
                  child: KpiCard(
                    label: kpis[i].label,
                    value: Money.kes(kpis[i].valueMinor),
                    sub: kpis[i].sub,
                    trend: kpis[i].points,
                    trendColor: _tone(t, kpis[i].tone),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: Space.md),
          const Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 2,
                child: Column(children: [
                  _CashFlowCard(),
                  SizedBox(height: Space.md),
                  _BranchesCard(),
                ]),
              ),
              SizedBox(width: Space.md),
              Expanded(
                child: Column(children: [
                  _AttentionCard(),
                  SizedBox(height: Space.md),
                  _LiveMpesaCard(),
                  SizedBox(height: Space.md),
                  _DailyEntriesCard(),
                ]),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CashFlowCard extends StatelessWidget {
  const _CashFlowCard();

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    Widget legend(Color c, String label) => Row(mainAxisSize: MainAxisSize.min, children: [
          StatusDot(c),
          const SizedBox(width: 6),
          MutedText(label),
        ]);
    return DirCard(
      child: Column(children: [
        CardHeader(
          title: 'Cash flow, last 14 days',
          trailing: Row(mainAxisSize: MainAxisSize.min, children: [
            legend(t.accent, 'In'),
            const SizedBox(width: 14),
            legend(t.mutedDim, 'Out'),
          ]),
        ),
        const CashFlowChart(),
      ]),
    );
  }
}

class _BranchesCard extends StatelessWidget {
  const _BranchesCard();

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final text = Theme.of(context).textTheme;
    return DirCard(
      child: Column(children: [
        const CardHeader(title: 'Branches', trailing: MutedText('Cash in today')),
        for (final b in branches)
          DirRow(children: [
            SizedBox(width: 90, child: Text(b.name, style: text.bodyMedium)),
            Expanded(
              child: Container(
                height: 5,
                decoration: BoxDecoration(color: t.border, borderRadius: BorderRadius.circular(3)),
                alignment: Alignment.centerLeft,
                child: FractionallySizedBox(
                  widthFactor: b.share,
                  child: Container(
                    height: 5,
                    decoration: BoxDecoration(color: t.accent, borderRadius: BorderRadius.circular(3)),
                  ),
                ),
              ),
            ),
            SizedBox(
              width: 96,
              child: Text(Money.plain(b.amountMinor), textAlign: TextAlign.right, style: text.bodyMedium),
            ),
            SizedBox(
              width: 48,
              child: MutedText(b.delta, color: t.success, align: TextAlign.right),
            ),
          ]),
      ]),
    );
  }
}

class _AttentionCard extends StatelessWidget {
  const _AttentionCard();

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final text = Theme.of(context).textTheme;
    return DirCard(
      child: Column(children: [
        CardHeader(title: 'Needs attention', trailing: MutedText('${attention.length}')),
        for (final a in attention)
          DirRow(children: [
            StatusDot(_tone(t, a.tone)),
            Expanded(child: Text(a.text, style: text.bodyMedium)),
            MutedText(a.action),
          ]),
      ]),
    );
  }
}

class _LiveMpesaCard extends StatelessWidget {
  const _LiveMpesaCard();

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final text = Theme.of(context).textTheme;
    return DirCard(
      child: Column(children: [
        CardHeader(
          title: 'Live M-PESA',
          leading: StatusDot(t.success),
          trailing: const MutedText('Till 5 *** 21'),
        ),
        for (final p in livePayments)
          DirRow(children: [
            Avatar(p.initials),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(p.name, style: text.bodyMedium),
                MutedText(p.sub),
              ]),
            ),
            Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
              Text(Money.plain(p.amountMinor), style: text.bodyMedium),
              MutedText(
                p.status == PayStatus.matched ? 'Matched' : 'Unmatched',
                color: p.status == PayStatus.matched ? t.success : t.warning,
              ),
            ]),
          ]),
      ]),
    );
  }
}

class _DailyEntriesCard extends StatelessWidget {
  const _DailyEntriesCard();

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final text = Theme.of(context).textTheme;
    final done = dailyEntries.where((e) => e.submittedAt != null).length;
    return DirCard(
      child: Column(children: [
        CardHeader(title: 'Daily entries', trailing: MutedText('$done of ${dailyEntries.length}')),
        for (final e in dailyEntries)
          DirRow(children: [
            Avatar(e.initials),
            Expanded(child: Text(e.name, style: text.bodyMedium)),
            MutedText(
              e.submittedAt ?? 'Not yet',
              color: e.submittedAt != null ? t.success : t.warning,
            ),
          ]),
      ]),
    );
  }
}
