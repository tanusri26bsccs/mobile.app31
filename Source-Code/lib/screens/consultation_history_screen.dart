import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _PastConsultation {
  const _PastConsultation({
    required this.petName,
    required this.vetName,
    required this.date,
    required this.reason,
    required this.advice,
    required this.type,
  });

  final String petName;
  final String vetName;
  final String date;
  final String reason;
  final String advice;
  final String type;
}

class _SavedRx {
  const _SavedRx({
    required this.petName,
    required this.medication,
    required this.dosage,
    required this.recommendations,
    required this.date,
  });

  final String petName;
  final String medication;
  final String dosage;
  final String recommendations;
  final String date;

  factory _SavedRx.fromJson(Map<String, dynamic> json) => _SavedRx(
        petName: json['petName'] as String? ?? '',
        medication: json['medication'] as String? ?? '',
        dosage: json['dosage'] as String? ?? '',
        recommendations: json['recommendations'] as String? ?? '',
        date: json['date'] as String? ?? '',
      );
}

class ConsultationHistoryScreen extends StatefulWidget {
  const ConsultationHistoryScreen({super.key});

  @override
  State<ConsultationHistoryScreen> createState() =>
      _ConsultationHistoryScreenState();
}

class _ConsultationHistoryScreenState extends State<ConsultationHistoryScreen> {
  static const _prescriptionsKey = 'pawcare_prescriptions';

  static const _pastConsultations = [
    _PastConsultation(
      petName: 'Buddy',
      vetName: 'Dr. Maya Patel',
      date: '18 Dec 2026',
      reason: 'Mild ear scratching and redness',
      advice:
          'Clean the outer ear gently with vet-approved solution twice a week. Avoid moisture after baths and return if shaking worsens.',
      type: 'Video Consult',
    ),
    _PastConsultation(
      petName: 'Buddy',
      vetName: 'Dr. Arjun Rao',
      date: '04 Dec 2026',
      reason: 'Diet & weight checkup',
      advice:
          'Maintain 2 balanced meals per day with fresh water. Reduce high-calorie treats and add a 15-minute evening walk.',
      type: 'Quick Chat',
    ),
  ];

  List<_SavedRx> _prescriptions = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadPrescriptions();
  }

  Future<void> _loadPrescriptions() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_prescriptionsKey);
    List<_SavedRx> items = [];
    if (raw != null && raw.isNotEmpty) {
      final list = jsonDecode(raw) as List<dynamic>;
      items = list
          .map((e) => _SavedRx.fromJson(e as Map<String, dynamic>))
          .toList();
    }
    if (!mounted) return;
    setState(() {
      _prescriptions = items;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('History & Prescriptions')),
      body: SafeArea(
        child: _loading
            ? const Center(child: CircularProgressIndicator())
            : ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  Text(
                    'Prescriptions',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  if (_prescriptions.isEmpty)
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Text(
                          'No prescriptions saved yet. Prescriptions issued by your veterinarian will appear here automatically.',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ),
                    )
                  else
                    for (final rx in _prescriptions) ...[
                      Card(
                        color: colors.primaryContainer,
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    Icons.medication_outlined,
                                    color: colors.onPrimaryContainer,
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      '${rx.petName} • ${rx.medication}',
                                      style:
                                          theme.textTheme.titleSmall?.copyWith(
                                        color: colors.onPrimaryContainer,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    rx.date,
                                    style: theme.textTheme.labelSmall?.copyWith(
                                      color: colors.onPrimaryContainer,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Text(
                                'Dosage: ${rx.dosage}',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: colors.onPrimaryContainer,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                rx.recommendations,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: colors.onPrimaryContainer,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                    ],
                  const SizedBox(height: 20),
                  Text(
                    'Previous Consultations & Advice',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  for (final item in _pastConsultations) ...[
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    '${item.petName} • ${item.vetName}',
                                    style: theme.textTheme.titleSmall?.copyWith(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                Chip(
                                  label: Text(
                                    item.type,
                                    style: theme.textTheme.labelSmall,
                                  ),
                                  visualDensity: VisualDensity.compact,
                                ),
                              ],
                            ),
                            Text(
                              item.date,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Reason: ${item.reason}',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              'Vet Advice: ${item.advice}',
                              style: theme.textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                  ],
                ],
              ),
      ),
    );
  }
}
