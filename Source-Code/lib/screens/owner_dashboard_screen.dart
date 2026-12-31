import 'package:material_ui/material_ui.dart';

import '../services/auth_service.dart';
import '../services/data_store_service.dart';
import 'chat_screen.dart';
import 'consultation_history_screen.dart';
import 'urgent_care_screen.dart';
import 'video_consult_screen.dart';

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

class _SymptomReport {
  const _SymptomReport({
    required this.petName,
    required this.symptoms,
    required this.severity,
    this.photoLabel,
  });

  final String petName;
  final String symptoms;
  final String severity;
  final String? photoLabel;
}

class _VetDirectoryEntry {
  const _VetDirectoryEntry({
    required this.name,
    required this.specialization,
    required this.experience,
    required this.rating,
  });

  final String name;
  final String specialization;
  final String experience;
  final String rating;
}

class _AppointmentItem {
  _AppointmentItem({
    required this.vetName,
    required this.service,
    required this.dateTime,
    required this.status,
  });

  final String vetName;
  final String service;
  String dateTime;
  String status;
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
  static const _severities = ['Mild', 'Moderate', 'Urgent'];
  static const _samplePhotos = [
    'skin_rash.jpg',
    'eye_check.jpg',
    'paw_swelling.jpg',
  ];

  final List<_PetProfile> _pets = [
    _PetProfile(
      name: 'Buddy',
      age: '3 yrs',
      breed: 'Golden Retriever',
      animalType: 'Dog',
    ),
  ];

  final List<_SymptomReport> _reports = [];

  static const _vetDirectory = [
    _VetDirectoryEntry(
      name: 'Dr. Maya Patel',
      specialization: 'Small Animal Medicine',
      experience: '8 yrs exp',
      rating: '4.9',
    ),
    _VetDirectoryEntry(
      name: 'Dr. Arjun Rao',
      specialization: 'Pet Nutrition & Wellness',
      experience: '6 yrs exp',
      rating: '4.8',
    ),
    _VetDirectoryEntry(
      name: 'Dr. Elena Roy',
      specialization: 'Dermatology & Skin Care',
      experience: '10 yrs exp',
      rating: '4.9',
    ),
    _VetDirectoryEntry(
      name: 'Dr. Kabir Sen',
      specialization: 'Exotic Pets & Rabbits',
      experience: '5 yrs exp',
      rating: '4.7',
    ),
  ];

  final _vetSearchCtrl = TextEditingController();
  String _vetQuery = '';

  static const _vets = [
    'Dr. Maya Patel',
    'Dr. Arjun Rao',
    'Dr. Elena Roy',
    'Dr. Kabir Sen',
  ];

  @override
  void initState() {
    super.initState();
    _loadOwnerData();
  }

  Future<void> _loadOwnerData() async {
    final store = DataStoreService.instance;
    final savedPets = await store.loadPets();
    final savedAppointments = await store.loadAppointments();
    final savedReports = await store.loadReports();
    if (!mounted) return;
    setState(() {
      if (savedPets.isNotEmpty) {
        _pets
          ..clear()
          ..addAll(
            savedPets.map(
              (p) => _PetProfile(
                name: p['name'] as String? ?? 'Pet',
                age: p['age'] as String? ?? 'Unknown',
                breed: p['breed'] as String? ?? 'Mixed',
                animalType: p['animalType'] as String? ?? 'Dog',
              ),
            ),
          );
      }
      if (savedAppointments.isNotEmpty) {
        _appointments
          ..clear()
          ..addAll(
            savedAppointments.map(
              (a) => _AppointmentItem(
                vetName: a['vetName'] as String? ?? '',
                service: a['service'] as String? ?? '',
                dateTime: a['dateTime'] as String? ?? '',
                status: a['status'] as String? ?? 'Scheduled',
              ),
            ),
          );
      }
      if (savedReports.isNotEmpty) {
        _reports
          ..clear()
          ..addAll(
            savedReports.map(
              (r) => _SymptomReport(
                petName: r['petName'] as String? ?? '',
                symptoms: r['symptoms'] as String? ?? '',
                severity: r['severity'] as String? ?? 'Mild',
                photoLabel: r['photoLabel'] as String?,
              ),
            ),
          );
      }
    });
  }

  Future<void> _persistOwnerData() async {
    final store = DataStoreService.instance;
    await store.savePets(
      _pets
          .map(
            (p) => {
              'name': p.name,
              'age': p.age,
              'breed': p.breed,
              'animalType': p.animalType,
            },
          )
          .toList(),
    );
    await store.saveAppointments(
      _appointments
          .map(
            (a) => {
              'vetName': a.vetName,
              'service': a.service,
              'dateTime': a.dateTime,
              'status': a.status,
            },
          )
          .toList(),
    );
    await store.saveReports(
      _reports
          .map(
            (r) => {
              'petName': r.petName,
              'symptoms': r.symptoms,
              'severity': r.severity,
              'photoLabel': r.photoLabel,
            },
          )
          .toList(),
    );
  }

  @override
  void dispose() {
    _vetSearchCtrl.dispose();
    super.dispose();
  }

  bool _remindersEnabled = true;

  static const _consultTypes = [
    'Video Consultation',
    'Quick Chat',
    'Nutrition Checkup',
  ];

  final List<_AppointmentItem> _appointments = [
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
                          _persistOwnerData();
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

  void _openSymptomForm() {
    final symptomsCtrl = TextEditingController();
    var selectedPet = _pets.isNotEmpty ? _pets.first.name : 'My Pet';
    var selectedSeverity = _severities.first;
    String? attachedPhoto;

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
                      'Submit Symptoms & Photo',
                      style: Theme.of(sheetContext)
                          .textTheme
                          .titleLarge
                          ?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),
                    if (_pets.isNotEmpty) ...[
                      Text(
                        'Select Pet',
                        style: Theme.of(sheetContext)
                            .textTheme
                            .labelLarge
                            ?.copyWith(fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 6),
                      Wrap(
                        spacing: 8,
                        children: _pets
                            .map(
                              (pet) => ChoiceChip(
                                label: Text(pet.name),
                                selected: selectedPet == pet.name,
                                onSelected: (_) => setSheetState(
                                  () => selectedPet = pet.name,
                                ),
                              ),
                            )
                            .toList(),
                      ),
                      const SizedBox(height: 12),
                    ],
                    TextField(
                      controller: symptomsCtrl,
                      maxLines: 3,
                      decoration: const InputDecoration(
                        labelText: 'Describe Symptoms',
                        hintText: 'e.g. scratching ear, low appetite...',
                        alignLabelWithHint: true,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Severity',
                      style: Theme.of(sheetContext)
                          .textTheme
                          .labelLarge
                          ?.copyWith(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 8,
                      children: _severities
                          .map(
                            (level) => ChoiceChip(
                              label: Text(level),
                              selected: selectedSeverity == level,
                              onSelected: (_) => setSheetState(
                                () => selectedSeverity = level,
                              ),
                            ),
                          )
                          .toList(),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Health Photo',
                      style: Theme.of(sheetContext)
                          .textTheme
                          .labelLarge
                          ?.copyWith(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: _samplePhotos
                          .map(
                            (photo) => ActionChip(
                              avatar: Icon(
                                attachedPhoto == photo
                                    ? Icons.check_circle
                                    : Icons.add_a_photo_outlined,
                                size: 16,
                              ),
                              label: Text(photo),
                              onPressed: () => setSheetState(() {
                                attachedPhoto =
                                    attachedPhoto == photo ? null : photo;
                              }),
                            ),
                          )
                          .toList(),
                    ),
                    const SizedBox(height: 18),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        onPressed: () {
                          final text = symptomsCtrl.text.trim();
                          if (text.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Please describe the symptoms.'),
                              ),
                            );
                            return;
                          }
                          setState(() {
                            _reports.insert(
                              0,
                              _SymptomReport(
                                petName: selectedPet,
                                symptoms: text,
                                severity: selectedSeverity,
                                photoLabel: attachedPhoto,
                              ),
                            );
                          });
                          _persistOwnerData();
                          Navigator.pop(sheetContext);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                'Symptom report submitted for $selectedPet.',
                              ),
                            ),
                          );
                        },
                        icon: const Icon(Icons.send_outlined),
                        label: const Text('Submit Report'),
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

  void _openBookingSheet() {
    var selectedVet = _vets.first;
    var selectedService = _consultTypes.first;
    var selectedDate = DateTime.now().add(const Duration(days: 1));
    var selectedTime = const TimeOfDay(hour: 10, minute: 30);

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (sheetContext, setSheetState) {
            final dateText =
                '${selectedDate.day}/${selectedDate.month}/${selectedDate.year}';
            final timeText = selectedTime.format(sheetContext);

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
                      'Book Appointment',
                      style: Theme.of(sheetContext)
                          .textTheme
                          .titleLarge
                          ?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Select Veterinarian',
                      style: Theme.of(sheetContext)
                          .textTheme
                          .labelLarge
                          ?.copyWith(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: _vets
                          .map(
                            (vet) => ChoiceChip(
                              label: Text(vet),
                              selected: selectedVet == vet,
                              onSelected: (_) =>
                                  setSheetState(() => selectedVet = vet),
                            ),
                          )
                          .toList(),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Consultation Type',
                      style: Theme.of(sheetContext)
                          .textTheme
                          .labelLarge
                          ?.copyWith(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: _consultTypes
                          .map(
                            (type) => ChoiceChip(
                              label: Text(type),
                              selected: selectedService == type,
                              onSelected: (_) =>
                                  setSheetState(() => selectedService = type),
                            ),
                          )
                          .toList(),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () async {
                              final picked = await showDatePicker(
                                context: sheetContext,
                                initialDate: selectedDate,
                                firstDate: DateTime.now(),
                                lastDate: DateTime.now()
                                    .add(const Duration(days: 90)),
                              );
                              if (picked != null) {
                                setSheetState(() => selectedDate = picked);
                              }
                            },
                            icon: const Icon(Icons.calendar_today_outlined),
                            label: Text(dateText),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () async {
                              final picked = await showTimePicker(
                                context: sheetContext,
                                initialTime: selectedTime,
                              );
                              if (picked != null) {
                                setSheetState(() => selectedTime = picked);
                              }
                            },
                            icon: const Icon(Icons.access_time),
                            label: Text(timeText),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        onPressed: () {
                          final formatted = '$dateText, $timeText';
                          setState(() {
                            _appointments.insert(
                              0,
                              _AppointmentItem(
                                vetName: selectedVet,
                                service: selectedService,
                                dateTime: formatted,
                                status: 'Scheduled',
                              ),
                            );
                          });
                          _persistOwnerData();
                          Navigator.pop(sheetContext);
                          showDialog<void>(
                            context: context,
                            builder: (dialogContext) => AlertDialog(
                              icon: const Icon(Icons.check_circle_outline),
                              title: const Text('Appointment Confirmed'),
                              content: Text(
                                'Your $selectedService with $selectedVet is confirmed for $formatted.\n\nA consultation reminder has been scheduled 30 minutes before start.',
                              ),
                              actions: [
                                FilledButton(
                                  onPressed: () => Navigator.pop(dialogContext),
                                  child: const Text('Got it'),
                                ),
                              ],
                            ),
                          );
                        },
                        icon: const Icon(Icons.check_circle_outline),
                        label: const Text('Confirm Appointment'),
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

  void _manageAppointment(_AppointmentItem appt) {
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
                'Manage Appointment',
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              Text('${appt.service} • ${appt.vetName}'),
              Text(
                '${appt.dateTime} (${appt.status})',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        setState(() => appt.status = 'Cancelled');
                        _persistOwnerData();
                        Navigator.pop(sheetContext);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Appointment cancelled.'),
                          ),
                        );
                      },
                      child: const Text('Cancel'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: FilledButton(
                      onPressed: () async {
                        final pickedDate = await showDatePicker(
                          context: sheetContext,
                          initialDate:
                              DateTime.now().add(const Duration(days: 1)),
                          firstDate: DateTime.now(),
                          lastDate:
                              DateTime.now().add(const Duration(days: 90)),
                        );
                        if (pickedDate == null || !sheetContext.mounted) return;
                        final pickedTime = await showTimePicker(
                          context: sheetContext,
                          initialTime: const TimeOfDay(hour: 11, minute: 0),
                        );
                        if (pickedTime == null || !sheetContext.mounted) return;
                        final formatted =
                            '${pickedDate.day}/${pickedDate.month}/${pickedDate.year}, ${pickedTime.format(sheetContext)}';
                        setState(() {
                          appt.dateTime = formatted;
                          appt.status = 'Rescheduled';
                        });
                        _persistOwnerData();
                        Navigator.pop(sheetContext);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Appointment rescheduled to $formatted.',
                            ),
                          ),
                        );
                      },
                      child: const Text('Reschedule'),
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

  void _startConsult(String type) {
    final targetPet = _pets.isNotEmpty ? _pets.first.name : 'My-Pet';
    if (type == 'Video Consult') {
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => VideoConsultScreen(
            roomName: '$targetPet-${widget.user.name}',
            petName: targetPet,
            participantLabel: 'Owner: ${widget.user.name}',
          ),
        ),
      );
      return;
    }
    if (type == 'Quick Chat') {
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => ChatScreen(
            roomId: '$targetPet-${widget.user.name}',
            petName: targetPet,
            currentUserName: widget.user.name,
            currentUserRole: widget.user.role,
          ),
        ),
      );
      return;
    }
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
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: _openSymptomForm,
              icon: const Icon(Icons.add_a_photo_outlined),
              label: const Text('Submit Symptoms & Health Photo'),
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const ConsultationHistoryScreen(),
                  ),
                );
              },
              icon: const Icon(Icons.history_edu_outlined),
              label: const Text('View History, Advice & Prescriptions'),
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: FilledButton.tonalIcon(
              style: FilledButton.styleFrom(
                backgroundColor: colors.errorContainer,
                foregroundColor: colors.onErrorContainer,
              ),
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const UrgentCareScreen(),
                  ),
                );
              },
              icon: const Icon(Icons.emergency_outlined),
              label: const Text('Urgent Care & Emergency Guide'),
            ),
          ),
          if (_reports.isNotEmpty) ...[
            const SizedBox(height: 22),
            Text(
              'Recent Symptom Reports',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            for (final report in _reports) ...[
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              report.petName,
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          Chip(
                            label: Text(
                              report.severity,
                              style: theme.textTheme.labelSmall,
                            ),
                            visualDensity: VisualDensity.compact,
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        report.symptoms,
                        style: theme.textTheme.bodyMedium,
                      ),
                      if (report.photoLabel != null) ...[
                        const SizedBox(height: 8),
                        Chip(
                          avatar: const Icon(Icons.image_outlined, size: 16),
                          label: Text(report.photoLabel!),
                          visualDensity: VisualDensity.compact,
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),
            ],
          ],
          const SizedBox(height: 22),
          const SizedBox(height: 22),
          Text(
            'Find a Veterinarian',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _vetSearchCtrl,
            onChanged: (value) => setState(() => _vetQuery = value.trim()),
            decoration: InputDecoration(
              hintText: 'Search by vet name or specialization...',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: _vetQuery.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () {
                        _vetSearchCtrl.clear();
                        setState(() => _vetQuery = '');
                      },
                    )
                  : null,
            ),
          ),
          const SizedBox(height: 10),
          Builder(
            builder: (context) {
              final q = _vetQuery.toLowerCase();
              final matches = q.isEmpty
                  ? _vetDirectory
                  : _vetDirectory
                      .where(
                        (v) =>
                            v.name.toLowerCase().contains(q) ||
                            v.specialization.toLowerCase().contains(q),
                      )
                      .toList();
              if (matches.isEmpty) {
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      'No veterinarians match "$_vetQuery".',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ),
                );
              }
              return Column(
                children: [
                  for (final vet in matches) ...[
                    Card(
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: colors.primaryContainer,
                          child: Icon(
                            Icons.medical_services_outlined,
                            color: colors.onPrimaryContainer,
                          ),
                        ),
                        title: Text(
                          vet.name,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        subtitle: Text(
                          '${vet.specialization} • ${vet.experience} • ★ ${vet.rating}',
                        ),
                        trailing: FilledButton.tonal(
                          onPressed: _openBookingSheet,
                          child: const Text('Book'),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                  ],
                ],
              );
            },
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Upcoming Appointments',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              FilledButton.tonalIcon(
                onPressed: _openBookingSheet,
                icon: const Icon(Icons.calendar_month_outlined),
                label: const Text('Book'),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Card(
            color: colors.secondaryContainer,
            child: SwitchListTile(
              secondary: Icon(
                Icons.notifications_active_outlined,
                color: colors.onSecondaryContainer,
              ),
              title: Text(
                'Consultation Reminders',
                style: TextStyle(
                  color: colors.onSecondaryContainer,
                  fontWeight: FontWeight.w600,
                ),
              ),
              subtitle: Text(
                _remindersEnabled
                    ? 'On — alerts 30 min before each visit'
                    : 'Off — enable to receive reminders',
                style: TextStyle(color: colors.onSecondaryContainer),
              ),
              value: _remindersEnabled,
              onChanged: (value) {
                setState(() => _remindersEnabled = value);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      value
                          ? 'Consultation reminders enabled.'
                          : 'Consultation reminders paused.',
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 10),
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
                onTap: () => _manageAppointment(appt),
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
