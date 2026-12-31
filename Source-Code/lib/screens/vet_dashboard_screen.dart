import 'package:material_ui/material_ui.dart';

import '../services/auth_service.dart';

class _ConsultRequest {
  _ConsultRequest({
    required this.petName,
    required this.ownerName,
    required this.animalType,
    required this.breed,
    required this.age,
    required this.symptoms,
    required this.severity,
    required this.requestedTime,
    this.photoLabel,
    this.status = 'Pending',
  });

  final String petName;
  final String ownerName;
  final String animalType;
  final String breed;
  final String age;
  final String symptoms;
  final String severity;
  final String requestedTime;
  final String? photoLabel;
  String status;
}

class VetDashboardScreen extends StatefulWidget {
  const VetDashboardScreen({
    super.key,
    required this.user,
    required this.onLogout,
  });

  final AuthUser user;
  final VoidCallback onLogout;

  @override
  State<VetDashboardScreen> createState() => _VetDashboardScreenState();
}

class _VetDashboardScreenState extends State<VetDashboardScreen> {
  final List<_ConsultRequest> _requests = [
    _ConsultRequest(
      petName: 'Buddy',
      ownerName: 'Riya Sharma',
      animalType: 'Dog',
      breed: 'Golden Retriever',
      age: '3 yrs',
      symptoms: 'Scratching left ear frequently and mild redness.',
      severity: 'Moderate',
      requestedTime: 'Today, 4:30 PM',
      photoLabel: 'skin_rash.jpg',
    ),
    _ConsultRequest(
      petName: 'Milo',
      ownerName: 'Karthik Nair',
      animalType: 'Cat',
      breed: 'British Shorthair',
      age: '2 yrs',
      symptoms: 'Slightly watery eyes since yesterday morning.',
      severity: 'Mild',
      requestedTime: 'Today, 5:15 PM',
      photoLabel: 'eye_check.jpg',
    ),
    _ConsultRequest(
      petName: 'Coco',
      ownerName: 'Ananya Verma',
      animalType: 'Rabbit',
      breed: 'Holland Lop',
      age: '1 yr',
      symptoms: 'Reduced appetite and low energy today.',
      severity: 'Urgent',
      requestedTime: 'ASAP',
    ),
  ];

  void _updateStatus(_ConsultRequest req, String newStatus) {
    setState(() => req.status = newStatus);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '$newStatus consultation request for ${req.petName}.',
        ),
      ),
    );
  }

  void _showPetDetails(_ConsultRequest req) {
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
                '${req.petName} — ${req.animalType}',
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Owner: ${req.ownerName}',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  Chip(label: Text('Breed: ${req.breed}')),
                  Chip(label: Text('Age: ${req.age}')),
                  Chip(label: Text('Severity: ${req.severity}')),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                'Reported Symptoms',
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(req.symptoms, style: theme.textTheme.bodyMedium),
              if (req.photoLabel != null) ...[
                const SizedBox(height: 10),
                Chip(
                  avatar: const Icon(Icons.image_outlined, size: 16),
                  label: Text(req.photoLabel!),
                ),
              ],
              const SizedBox(height: 18),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.pop(sheetContext);
                        _updateStatus(req, 'Declined');
                      },
                      child: const Text('Decline'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: FilledButton(
                      onPressed: () {
                        Navigator.pop(sheetContext);
                        _updateStatus(req, 'Accepted');
                      },
                      child: const Text('Accept'),
                    ),
                  ),
                ],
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
    final pendingCount = _requests.where((r) => r.status == 'Pending').length;
    final acceptedCount = _requests.where((r) => r.status == 'Accepted').length;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Dr. ${widget.user.name}',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Veterinarian Dashboard',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton.filledTonal(
                tooltip: 'Log Out',
                onPressed: widget.onLogout,
                icon: const Icon(Icons.logout),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: Card(
                  color: colors.primaryContainer,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '$pendingCount',
                          style: theme.textTheme.headlineMedium?.copyWith(
                            color: colors.onPrimaryContainer,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'Pending Requests',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colors.onPrimaryContainer,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Card(
                  color: colors.secondaryContainer,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '$acceptedCount',
                          style: theme.textTheme.headlineMedium?.copyWith(
                            color: colors.onSecondaryContainer,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'Accepted Today',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colors.onSecondaryContainer,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          Text(
            'Consultation Requests',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          for (final req in _requests) ...[
            Card(
              child: InkWell(
                borderRadius: BorderRadius.circular(20),
                onTap: () => _showPetDetails(req),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: colors.primaryContainer,
                            child: Icon(
                              Icons.pets,
                              color: colors.onPrimaryContainer,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '${req.petName} • ${req.breed}',
                                  style: theme.textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  '${req.ownerName} • ${req.requestedTime}',
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: colors.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Chip(
                            label: Text(
                              req.status,
                              style: theme.textTheme.labelSmall,
                            ),
                            visualDensity: VisualDensity.compact,
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        req.symptoms,
                        style: theme.textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Chip(
                            label: Text(
                              req.severity,
                              style: theme.textTheme.labelSmall,
                            ),
                            visualDensity: VisualDensity.compact,
                          ),
                          if (req.photoLabel != null) ...[
                            const SizedBox(width: 8),
                            Chip(
                              avatar: const Icon(Icons.image_outlined, size: 14),
                              label: Text(
                                req.photoLabel!,
                                style: theme.textTheme.labelSmall,
                              ),
                              visualDensity: VisualDensity.compact,
                            ),
                          ],
                          const Spacer(),
                          TextButton(
                            onPressed: () => _showPetDetails(req),
                            child: const Text('View Pet'),
                          ),
                        ],
                      ),
                      if (req.status == 'Pending') ...[
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton(
                                onPressed: () => _updateStatus(req, 'Declined'),
                                child: const Text('Decline'),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: FilledButton(
                                onPressed: () => _updateStatus(req, 'Accepted'),
                                child: const Text('Accept'),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
          ],
        ],
      ),
    );
  }
}
