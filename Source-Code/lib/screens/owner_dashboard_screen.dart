import 'package:material_ui/material_ui.dart';

import '../services/auth_service.dart';

class _PetProfile {
  _PetProfile({
    required this.name,
    required this.age,
    required this.breed,
    required this.animalType,
  });

  String name;
  String age;
  String breed;
  String animalType;
}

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
  static const _animalTypes = ['Dog', 'Cat', 'Bird', 'Rabbit', 'Other'];

  final List<_PetProfile> _pets = [
    _PetProfile(
      name: 'Buddy',
      age: '3 yrs',
      breed: 'Golden Retriever',
      animalType: 'Dog',
    ),
  ];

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

  void _openPetForm({int? editIndex}) {
    final isEditing = editIndex != null;
    final existing = isEditing ? _pets[editIndex] : null;
    final nameCtrl = TextEditingController(text: existing?.name ?? '');
    final ageCtrl = TextEditingController(text: existing?.age ?? '');
    final breedCtrl = TextEditingController(text: existing?.breed ?? '');
    var selectedType = existing?.animalType ?? _animalTypes.first;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (sheetContext, setSheetState) {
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
                      isEditing ? 'Edit Pet' : 'Add New Pet',
                      style: Theme.of(sheetContext)
                          .textTheme
                          .titleLarge
                          ?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 14),
                    TextField(
                      controller: nameCtrl,
                      textCapitalization: TextCapitalization.words,
                      decoration: const InputDecoration(
                        labelText: 'Pet Name',
                        prefixIcon: Icon(Icons.pets_outlined),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: ageCtrl,
                            decoration: const InputDecoration(
                              labelText: 'Age',
                              prefixIcon: Icon(Icons.cake_outlined),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: TextField(
                            controller: breedCtrl,
                            textCapitalization: TextCapitalization.words,
                            decoration: const InputDecoration(
                              labelText: 'Breed',
                              prefixIcon: Icon(Icons.badge_outlined),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Animal Type',
                      style: Theme.of(sheetContext)
                          .textTheme
                          .labelLarge
                          ?.copyWith(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: _animalTypes
                          .map(
                            (type) => ChoiceChip(
                              label: Text(type),
                              selected: selectedType == type,
                              onSelected: (_) =>
                                  setSheetState(() => selectedType = type),
                            ),
                          )
                          .toList(),
                    ),
                    const SizedBox(height: 18),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: () {
                          final name = nameCtrl.text.trim();
                          final age = ageCtrl.text.trim();
                          final breed = breedCtrl.text.trim();
                          if (name.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Please enter your pet’s name.'),
                              ),
                            );
                            return;
                          }
                          setState(() {
                            if (isEditing) {
                              _pets[editIndex]
                                ..name = name
                                ..age = age.isEmpty ? 'Unknown' : age
                                ..breed = breed.isEmpty ? 'Mixed' : breed
                                ..animalType = selectedType;
                            } else {
                              _pets.add(
                                _PetProfile(
                                  name: name,
                                  age: age.isEmpty ? 'Unknown' : age,
                                  breed: breed.isEmpty ? 'Mixed' : breed,
                                  animalType: selectedType,
                                ),
                              );
                            }
                          });
                          Navigator.pop(sheetContext);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                isEditing
                                    ? '$name updated.'
                                    : '$name added to your pets.',
                              ),
                            ),
                          );
                        },
                        child: Text(isEditing ? 'Save Changes' : 'Add Pet'),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _startConsult(String type) {
    final targetPet = _pets.isNotEmpty ? _pets.first.name : 'your pet';
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Starting $type for $targetPet. Connecting to a vet...'),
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
          Row(
            children: [
              Expanded(
                child: Text(
                  'My Pets (${_pets.length})',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              FilledButton.tonalIcon(
                onPressed: () => _openPetForm(),
                icon: const Icon(Icons.add),
                label: const Text('Add Pet'),
              ),
            ],
          ),
          const SizedBox(height: 10),
          for (var i = 0; i < _pets.length; i++) ...[
            Card(
              color: colors.primaryContainer,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 24,
                      backgroundColor: colors.primary,
                      foregroundColor: colors.onPrimary,
                      child: const Icon(Icons.pets, size: 24),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _pets[i].name,
                            style: theme.textTheme.titleMedium?.copyWith(
                              color: colors.onPrimaryContainer,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${_pets[i].breed} • ${_pets[i].age}',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: colors.onPrimaryContainer,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Chip(
                            label: Text(_pets[i].animalType),
                            visualDensity: VisualDensity.compact,
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      tooltip: 'Edit Pet',
                      onPressed: () => _openPetForm(editIndex: i),
                      icon: Icon(
                        Icons.edit_outlined,
                        color: colors.onPrimaryContainer,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
          ],
          const SizedBox(height: 12),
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
