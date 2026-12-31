import 'package:material_ui/material_ui.dart';

import '../services/auth_service.dart';

class _AppointmentItem {
  const _AppointmentItem({
    required this.vetName,
    required this.service,
    required this.dateTime,
    required this.status,
  });

  final String vetName;
  final String service;
  final String dateTime;
  final String status;
}

class OwnerDashboardScreen extends StatefulWidget {
  const OwnerDashboardScreen({
    super.key,
    required this.user,
    required this.onLogout,
  });

  final AuthUser user;
  final VoidCallback onLogout;

  @override
  State<OwnerDashboardScreen> createState() => _OwnerDashboardScreenState();
}

class _OwnerDashboardScreenState extends State<OwnerDashboardScreen> {
  String _petName = 'Buddy';
  String _petSpecies = 'Golden Retriever • Dog';
  String _petAge = '3 yrs';
  String _petWeight = '28 kg';

  static const _appointments = [
    _AppointmentItem(
      vetName: 'Dr. Maya Patel',
      service: 'Video Consultation',
      dateTime: 'Today, 4:30 PM',
      status: 'Confirmed',
    ),
    _AppointmentItem(
      vetName: 'Dr. Arjun Rao',
      service: 'Nutrition Checkup',
      dateTime: 'Fri, 11:00 AM',
      status: 'Scheduled',
    ),
  ];

  void _editPetDetails() {
    final nameCtrl = TextEditingController(text: _petName);
    final speciesCtrl = TextEditingController(text: _petSpecies);
    final ageCtrl = TextEditingController(text: _petAge);
    final weightCtrl = TextEditingController(text: _petWeight);

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (sheetContext) {
        return Padding(
          padding: EdgeInsets.fromLTRB(
            20,
            4,
            20,
            MediaQuery.of(sheetContext).viewInsets.bottom + 24,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Edit Pet Details',
                style: Theme.of(sheetContext).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: nameCtrl,
                decoration: const InputDecoration(labelText: 'Pet Name'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: speciesCtrl,
                decoration: const InputDecoration(labelText: 'Breed & Species'),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: ageCtrl,
                      decoration: const InputDecoration(labelText: 'Age'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      controller: weightCtrl,
                      decoration: const InputDecoration(labelText: 'Weight'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () {
                    setState(() {
                      if (nameCtrl.text.trim().isNotEmpty) {
                        _petName = nameCtrl.text.trim();
                      }
                      if (speciesCtrl.text.trim().isNotEmpty) {
                        _petSpecies = speciesCtrl.text.trim();
                      }
                      if (ageCtrl.text.trim().isNotEmpty) {
                        _petAge = ageCtrl.text.trim();
                      }
                      if (weightCtrl.text.trim().isNotEmpty) {
                        _petWeight = weightCtrl.text.trim();
                      }
                    });
                    Navigator.pop(sheetContext);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Pet details updated.')),
                    );
                  },
                  child: const Text('Save Changes'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _startConsult(String type) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Starting $type for $_petName. Connecting to a vet...'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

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
                      'Hello, ${widget.user.name}',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Pet Owner Dashboard',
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
          const SizedBox(height: 20),
          Card(
            color: colors.primaryContainer,
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 26,
                        backgroundColor: colors.primary,
                        foregroundColor: colors.onPrimary,
                        child: const Icon(Icons.pets, size: 28),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _petName,
                              style: theme.textTheme.titleLarge?.copyWith(
                                color: colors.onPrimaryContainer,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              _petSpecies,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: colors.onPrimaryContainer,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        tooltip: 'Edit Pet',
                        onPressed: _editPetDetails,
                        icon: Icon(
                          Icons.edit_outlined,
                          color: colors.onPrimaryContainer,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      Chip(
                        avatar: const Icon(Icons.cake_outlined, size: 16),
                        label: Text('Age: $_petAge'),
                      ),
                      Chip(
                        avatar: const Icon(Icons.monitor_weight_outlined, size: 16),
                        label: Text('Weight: $_petWeight'),
                      ),
                      const Chip(
                        avatar: Icon(Icons.verified_outlined, size: 16),
                        label: Text('Vaccinated'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 22),
          Text(
            'Start a Consultation',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  onPressed: () => _startConsult('Video Consult'),
                  icon: const Icon(Icons.videocam_outlined),
                  label: const Text('Video'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: FilledButton.tonalIcon(
                  onPressed: () => _startConsult('Quick Chat'),
                  icon: const Icon(Icons.chat_bubble_outline),
                  label: const Text('Chat'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          Text(
            'Upcoming Appointments',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          for (final appt in _appointments) ...[
            Card(
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                leading: CircleAvatar(
                  backgroundColor: colors.secondaryContainer,
                  child: Icon(
                    Icons.calendar_today_outlined,
                    size: 20,
                    color: colors.onSecondaryContainer,
                  ),
                ),
                title: Text(
                  appt.service,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: Text('${appt.vetName} • ${appt.dateTime}'),
                trailing: Chip(
                  label: Text(
                    appt.status,
                    style: theme.textTheme.labelSmall,
                  ),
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
