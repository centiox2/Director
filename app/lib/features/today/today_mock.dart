import 'package:flutter/material.dart';

import '../../core/util/phone_mask.dart';

/// Demo data matching the design file. Replaced by API data in slice 2.
/// Amounts are minor units (KES cents).

enum Tone { success, muted, warning, accent, danger }

enum PayStatus { matched, unmatched }

class KpiData {
  const KpiData(this.label, this.valueMinor, this.sub, this.tone, this.points);
  final String label;
  final int valueMinor;
  final String sub;
  final Tone tone;
  final List<Offset> points; // 100 x 28 box
}

class BranchCash {
  const BranchCash(this.name, this.share, this.amountMinor, this.delta);
  final String name;
  final double share;
  final int amountMinor;
  final String delta;
}

class AttentionItem {
  const AttentionItem(this.tone, this.text, this.action);
  final Tone tone;
  final String text;
  final String action;
}

class LivePayment {
  const LivePayment(this.initials, this.name, this.sub, this.amountMinor, this.status);
  final String initials;
  final String name;
  final String sub;
  final int amountMinor;
  final PayStatus status;
}

class DailyEntry {
  const DailyEntry(this.initials, this.name, this.submittedAt);
  final String initials;
  final String name;
  final String? submittedAt; // null = not yet
}

const kpis = <KpiData>[
  KpiData('Cash in', 12840000, '+12% vs last Thursday', Tone.success,
      [Offset(0, 22), Offset(15, 18), Offset(30, 20), Offset(45, 12), Offset(60, 14), Offset(75, 8), Offset(100, 3)]),
  KpiData('Cash out', 4125000, '6 expenses, 2 pending', Tone.muted,
      [Offset(0, 10), Offset(15, 14), Offset(30, 8), Offset(45, 16), Offset(60, 12), Offset(75, 18), Offset(100, 14)]),
  KpiData('Owed to you', 8600000, '4 customers, 1 overdue', Tone.warning,
      [Offset(0, 6), Offset(15, 8), Offset(30, 7), Offset(45, 12), Offset(60, 14), Offset(75, 16), Offset(100, 20)]),
  KpiData('Net today', 8715000, 'Best day this week', Tone.accent,
      [Offset(0, 24), Offset(15, 20), Offset(30, 22), Offset(45, 14), Offset(60, 16), Offset(75, 9), Offset(100, 4)]),
];

/// Cash flow, last 14 days, in a 700 x 180 box.
const cashIn14 = <Offset>[
  Offset(0, 120), Offset(54, 105), Offset(108, 112), Offset(162, 90), Offset(216, 96),
  Offset(270, 70), Offset(324, 78), Offset(378, 55), Offset(432, 62), Offset(486, 40),
  Offset(540, 48), Offset(594, 30), Offset(648, 34), Offset(700, 18),
];
const cashOut14 = <Offset>[
  Offset(0, 150), Offset(54, 146), Offset(108, 152), Offset(162, 140), Offset(216, 148),
  Offset(270, 142), Offset(324, 150), Offset(378, 138), Offset(432, 146), Offset(486, 140),
  Offset(540, 148), Offset(594, 136), Offset(648, 144), Offset(700, 142),
];

const branches = <BranchCash>[
  BranchCash('Nakuru', 0.72, 9260000, '+9%'),
  BranchCash('Eldoret', 0.38, 3580000, '+21%'),
];

const attention = <AttentionItem>[
  AttentionItem(Tone.danger, 'Till is KES 6,200 below recorded sales', 'Review'),
  AttentionItem(Tone.warning, 'Mama Njeri owes 24,000, 12 days late', 'Remind'),
  AttentionItem(Tone.warning, 'Cooking oil below 5 units, Nakuru', 'Reorder'),
];

final livePayments = <LivePayment>[
  const LivePayment('JO', 'J. Otieno', 'M-PESA till, 09:14', 450000, PayStatus.matched),
  const LivePayment('AC', 'A. Chebet', 'M-PESA till, 10:32', 80000, PayStatus.matched),
  LivePayment('??', maskPhone('0712000904'), 'M-PESA till, 09:41', 1200000, PayStatus.unmatched),
];

const dailyEntries = <DailyEntry>[
  DailyEntry('WK', 'Wanjiru K.', 'Submitted 5:42 pm'),
  DailyEntry('PM', 'Peter M.', 'Submitted 5:30 pm'),
  DailyEntry('LA', 'Lydia A.', null),
];
