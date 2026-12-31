import 'package:material_ui/material_ui.dart';

class _ServiceItem {
  const _ServiceItem({
    required this.title,
    required this.category,
    required this.duration,
    required this.price,
    required this.description,
    required this.icon,
  });

  final String title;
  final String category;
  final String duration;
  final String price;
  final String description;
  final IconData icon;
}

class ServicesScreen extends StatefulWidget {
  const ServicesScreen({super.key});

  @override
  State<ServicesScreen> createState() => _ServicesScreenState();
}

class _ServicesScreenState extends State<ServicesScreen> {
  static const _categories = ['All', 'Consult', 'Wellness', 'Urgent'];

  static const _services = [
    _ServiceItem(
      title: 'Video Consultation',
      category: 'Consult',
      duration: '20 min',
      price: '\$29',
      description: 'Live face-to-face checkup with a licensed veterinarian.',
      icon: Icons.videocam_outlined,
    ),
    _ServiceItem(
      title: 'Quick Vet Chat',
      category: 'Consult',
      duration: '15 min',
      price: '\$15',
      description: 'Fast messaging guidance for everyday pet questions.',
      icon: Icons.chat_bubble_outline,
    ),
    _ServiceItem(
      title: 'Symptom Triage',
      category: 'Urgent',
      duration: '10 min',
      price: '\$19',
      description: 'Immediate assessment to decide if an ER visit is needed.',
      icon: Icons.medical_services_outlined,
    ),
    _ServiceItem(
      title: 'Nutrition & Wellness',
      category: 'Wellness',
      duration: '25 min',
      price: '\$24',
      description: 'Tailored diet, weight, and preventive care guidance.',
      icon: Icons.favorite_outline,
    ),
    _ServiceItem(
      title: 'Vaccination Schedule',
      category: 'Wellness',
      duration: '15 min',
      price: '\$12',
      description: 'Review puppy, kitten, and annual booster timelines.',
      icon: Icons.vaccines_outlined,
    ),
  ];

  String _selectedCategory = 'All';

  void _bookService(BuildContext context, _ServiceItem service) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (sheetContext) {
        final theme = Theme.of(sheetContext);
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                service.title,
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                '${service.duration} • ${service.price}',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 10),
              Text(service.description, style: theme.textTheme.bodyMedium),
              const SizedBox(height: 18),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () {
                    Navigator.pop(sheetContext);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Request sent for ${service.title}. A vet will connect soon.',
                        ),
                      ),
                    );
                  },
                  icon: const Icon(Icons.check_circle_outline),
                  label: const Text('Confirm Request'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final filtered = _selectedCategory == 'All'
        ? _services
        : _services.where((s) => s.category == _selectedCategory).toList();

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            'Our Services',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Choose the right care option for your pet.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            children: _categories
                .map(
                  (category) => ChoiceChip(
                    label: Text(category),
                    selected: _selectedCategory == category,
                    onSelected: (_) =>
                        setState(() => _selectedCategory = category),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 16),
          for (final service in filtered) ...[
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 22,
                      backgroundColor: colors.primaryContainer,
                      child: Icon(
                        service.icon,
                        color: colors.onPrimaryContainer,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            service.title,
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            service.description,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            '${service.duration} • ${service.price}',
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: colors.primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    FilledButton.tonal(
                      onPressed: () => _bookService(context, service),
                      child: const Text('Book'),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
          ],
        ],
      ),
    );
  }
}
