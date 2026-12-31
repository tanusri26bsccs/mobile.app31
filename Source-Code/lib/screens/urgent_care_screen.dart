import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

class _EmergencyClinic {
  const _EmergencyClinic({
    required this.name,
    required this.address,
    required this.phone,
    required this.hours,
    required this.distance,
  });

  final String name;
  final String address;
  final String phone;
  final String hours;
  final String distance;
}

class UrgentCareScreen extends StatelessWidget {
  const UrgentCareScreen({super.key});

  static const _redFlags = [
    'Difficulty breathing, choking, or pale/blue gums',
    'Heavy bleeding or deep wounds that will not stop',
    'Seizures, collapse, or sudden loss of consciousness',
    'Suspected poisoning (chocolate, medications, plants, chemicals)',
    'Severe vomiting, diarrhea, or a swollen, hard abdomen',
    'Hit by a vehicle, fall, or major physical trauma',
    'Unable to urinate or extreme pain/crying out',
  ];

  static const _clinics = [
    _EmergencyClinic(
      name: 'PawCare 24/7 Emergency Hospital',
      address: '142 Green Park Road, Central District',
      phone: '+1 (555) 234-8899',
      hours: 'Open 24 Hours',
      distance: '1.8 km away',
    ),
    _EmergencyClinic(
      name: 'CityVet Trauma & Critical Care',
      address: '58 Lakeview Avenue, West End',
      phone: '+1 (555) 876-4410',
      hours: 'Open 24 Hours',
      distance: '3.4 km away',
    ),
    _EmergencyClinic(
      name: 'Companion Animal Urgent Clinic',
      address: '19 Oakwood Street, Northside',
      phone: '+1 (555) 391-7722',
      hours: '7:00 AM – 12:00 AM',
      distance: '4.1 km away',
    ),
  ];

  Future<void> _copyText(
    BuildContext context,
    String text,
    String label,
  ) async {
    await Clipboard.setData(ClipboardData(text: text));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$label copied: $text')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Urgent Care & Emergency')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Card(
              color: colors.errorContainer,
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.warning_amber_rounded,
                      size: 32,
                      color: colors.onErrorContainer,
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Emergency? Go to a Clinic Now',
                            style: theme.textTheme.titleMedium?.copyWith(
                              color: colors.onErrorContainer,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Telehealth is not a substitute for in-person emergency care. If your pet shows any severe signs below, head directly to the nearest veterinary clinic.',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: colors.onErrorContainer,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 22),
            Text(
              'When to Visit a Clinic Immediately',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    for (final item in _redFlags) ...[
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.emergency_outlined,
                            size: 18,
                            color: colors.error,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              item,
                              style: theme.textTheme.bodyMedium,
                            ),
                          ),
                        ],
                      ),
                      if (item != _redFlags.last) const SizedBox(height: 10),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 22),
            Text(
              'Before You Leave',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    _TipRow(
                      icon: Icons.phone_in_talk_outlined,
                      text: 'Call the clinic on your way so the team can prepare.',
                    ),
                    SizedBox(height: 8),
                    _TipRow(
                      icon: Icons.health_and_safety_outlined,
                      text: 'Keep your pet warm, calm, and safely restrained.',
                    ),
                    SizedBox(height: 8),
                    _TipRow(
                      icon: Icons.medication_outlined,
                      text: 'Do not give human medications without a vet’s advice.',
                    ),
                    SizedBox(height: 8),
                    _TipRow(
                      icon: Icons.folder_shared_outlined,
                      text: 'Bring any toxin packaging, current meds, or vet records.',
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 22),
            Text(
              'Nearby Emergency Clinics',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            for (final clinic in _clinics) ...[
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: colors.errorContainer,
                            child: Icon(
                              Icons.local_hospital_outlined,
                              color: colors.onErrorContainer,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  clinic.name,
                                  style: theme.textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  '${clinic.hours} • ${clinic.distance}',
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: colors.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        clinic.address,
                        style: theme.textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: FilledButton.icon(
                              onPressed: () =>
                                  _copyText(context, clinic.phone, 'Phone'),
                              icon: const Icon(Icons.phone_outlined, size: 18),
                              label: const Text('Copy Phone'),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: () =>
                                  _copyText(context, clinic.address, 'Address'),
                              icon: const Icon(
                                Icons.directions_outlined,
                                size: 18,
                              ),
                              label: const Text('Copy Address'),
                            ),
                          ),
                        ],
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

class _TipRow extends StatelessWidget {
  const _TipRow({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18, color: Theme.of(context).colorScheme.primary),
        const SizedBox(width: 10),
        Expanded(
          child: Text(text, style: Theme.of(context).textTheme.bodyMedium),
        ),
      ],
    );
  }
}
