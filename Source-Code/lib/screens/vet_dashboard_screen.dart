import 'package:material_ui/material_ui.dart';

import '../services/auth_service.dart';
import 'chat_screen.dart';
import 'video_consult_screen.dart';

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
  late String _vetName;
  String _qualification = 'BVSc & AH, MVSc';
  String _experience = '7 years';
  String _specialization = 'Small Animal Medicine';

  @override
  void initState() {
    super.initState();
    _vetName = widget.user.name;
  }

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

  void _editProfile() {
    final nameCtrl = TextEditingController(text: _vetName);
    final qualCtrl = TextEditingController(text: _qualification);
    final expCtrl = TextEditingController(text: _experience);
    final specCtrl = TextEditingController(text: _specialization);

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
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Edit Veterinarian Profile',
                  style: Theme.of(sheetContext).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: nameCtrl,
                  textCapitalization: TextCapitalization.words,
                  decoration: const InputDecoration(
                    labelText: 'Full Name',
                    prefixIcon: Icon(Icons.person_outline),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: qualCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Qualification',
                    prefixIcon: Icon(Icons.school_outlined),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: expCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Experience',
                    prefixIcon: Icon(Icons.work_history_outlined),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: specCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Specialization',
                    prefixIcon: Icon(Icons.medical_services_outlined),
                  ),
                ),
                const SizedBox(height: 18),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () {
                      setState(() {
                        if (nameCtrl.text.trim().isNotEmpty) {
                          _vetName = nameCtrl.text.trim();
                        }
                        if (qualCtrl.text.trim().isNotEmpty) {
                          _qualification = qualCtrl.text.trim();
                        }
                        if (expCtrl.text.trim().isNotEmpty) {
                          _experience = expCtrl.text.trim();
                        }
                        if (specCtrl.text.trim().isNotEmpty) {
                          _specialization = specCtrl.text.trim();
                        }
                      });
                      Navigator.pop(sheetContext);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Veterinarian profile updated.'),
                        ),
                      );
                    },
                    child: const Text('Save Profile'),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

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
                        _updateStatus(req, 'Rejected');
                      },
                      child: const Text('Reject'),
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
                      'Dr. $_vetName',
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
          const SizedBox(height: 16),
          Card(
            color: colors.primaryContainer,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 26,
                        backgroundColor: colors.primary,
                        foregroundColor: colors.onPrimary,
                        child: const Icon(Icons.medical_services_outlined),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Dr. $_vetName',
                              style: theme.textTheme.titleMedium?.copyWith(
                                color: colors.onPrimaryContainer,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              _specialization,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: colors.onPrimaryContainer,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        tooltip: 'Edit Profile',
                        onPressed: _editProfile,
                        icon: Icon(
                          Icons.edit_outlined,
                          color: colors.onPrimaryContainer,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      Chip(
                        avatar: const Icon(Icons.school_outlined, size: 16),
                        label: Text(_qualification),
                      ),
                      Chip(
                        avatar: const Icon(Icons.work_history_outlined, size: 16),
                        label: Text(_experience),
                      ),
                    ],
                  ),
                ],
              ),
            ),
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
                                onPressed: () => _updateStatus(req, 'Rejected'),
                                child: const Text('Reject'),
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
                      if (req.status == 'Accepted') ...[
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: FilledButton.icon(
                                onPressed: () {
                                  Navigator.of(context).push(
                                    MaterialPageRoute<void>(
                                      builder: (_) => VideoConsultScreen(
                                        roomName:
                                            '${req.petName}-${req.ownerName}',
                                        petName: req.petName,
                                        participantLabel:
                                            'Owner: ${req.ownerName}',
                                      ),
                                    ),
                                  );
                                },
                                icon: const Icon(Icons.video_call),
                                label: const Text('Video Call'),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: FilledButton.tonalIcon(
                                onPressed: () {
                                  Navigator.of(context).push(
                                    MaterialPageRoute<void>(
                                      builder: (_) => ChatScreen(
                                        roomId:
                                            '${req.petName}-${req.ownerName}',
                                        petName: req.petName,
                                        currentUserName: _vetName,
                                        currentUserRole: 'Veterinarian',
                                      ),
                                    ),
                                  );
                                },
                                icon: const Icon(Icons.chat_bubble_outline),
                                label: const Text('Live Chat'),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton(
                                onPressed: () =>
                                    _updateStatus(req, 'Cancelled'),
                                child: const Text('Cancel'),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: FilledButton.tonal(
                                onPressed: () =>
                                    _updateStatus(req, 'Completed'),
                                child: const Text('Mark Completed'),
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
