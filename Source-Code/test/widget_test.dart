import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:rainwater_calculator/app.dart';
import 'package:rainwater_calculator/screens/urgent_care_screen.dart';
import 'package:rainwater_calculator/screens/video_consult_screen.dart';
import 'package:rainwater_calculator/services/auth_service.dart';
import 'package:rainwater_calculator/services/chat_service.dart';
import 'package:rainwater_calculator/services/data_store_service.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('App shell renders Home, About, Services, and Login navigation',
      (tester) async {
    await tester.pumpWidget(const PetTelehealthApp());
    expect(find.text('Welcome to PawCare'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('About'), findsOneWidget);
    expect(find.text('Services'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);

    await tester.tap(find.text('About'));
    await tester.pumpAndSettle();
    expect(find.text('About PawCare'), findsOneWidget);

    await tester.tap(find.text('Services'));
    await tester.pumpAndSettle();
    expect(find.text('Our Services'), findsOneWidget);

    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle();
    expect(find.text('Pet Owner Login'), findsOneWidget);
  });

  testWidgets('UrgentCareScreen shows emergency banner and clinics',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: UrgentCareScreen()),
    );
    expect(find.text('Emergency? Go to a Clinic Now'), findsOneWidget);
    expect(find.text('Nearby Emergency Clinics'), findsOneWidget);
  });

  testWidgets('VideoConsultScreen builds Jitsi Meet URL and toggles call',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: VideoConsultScreen(
          roomName: 'Buddy Riya',
          petName: 'Buddy',
          participantLabel: 'Owner: Riya',
        ),
      ),
    );
    expect(find.text('https://meet.jit.si/PawCare-Buddy-Riya'), findsOneWidget);
    await tester.tap(find.text('Start Jitsi Video Consultation'));
    await tester.pump();
    expect(find.text('Connected to Jitsi Room'), findsOneWidget);
  });

  test('AuthService registers and authenticates a user', () async {
    final auth = AuthService();
    final err = await auth.register(
      name: 'Riya',
      email: 'riya@example.com',
      password: 'password123',
      role: 'Pet Owner',
    );
    expect(err, isNull);

    final user = await auth.login(
      email: 'riya@example.com',
      password: 'password123',
    );
    expect(user, isNotNull);
    expect(user?.name, 'Riya');
  });

  test('ChatService persists and reads room messages', () async {
    final chat = ChatService.instance;
    await chat.sendMessage(
      roomId: 'Buddy Riya',
      senderName: 'Riya',
      senderRole: 'Pet Owner',
      text: 'Hello doctor!',
    );
    final messages = await chat.getMessages('Buddy Riya');
    expect(messages.length, 1);
    expect(messages.first.text, 'Hello doctor!');
  });

  test('DataStoreService saves and loads pets and appointments', () async {
    final store = DataStoreService.instance;
    await store.savePets([
      {'name': 'Buddy', 'age': '3 yrs', 'breed': 'Labrador', 'animalType': 'Dog'},
    ]);
    await store.saveAppointments([
      {
        'vetName': 'Dr. Maya Patel',
        'service': 'Video Consultation',
        'dateTime': 'Tomorrow, 10:30 AM',
        'status': 'Scheduled',
      },
    ]);

    final pets = await store.loadPets();
    final appts = await store.loadAppointments();
    expect(pets.length, 1);
    expect(appts.length, 1);
  });
}
