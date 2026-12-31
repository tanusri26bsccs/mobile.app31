import 'dart:async';
import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class ChatMessage {
  const ChatMessage({
    required this.id,
    required this.roomId,
    required this.senderName,
    required this.senderRole,
    required this.text,
    required this.sentAtIso,
  });

  final String id;
  final String roomId;
  final String senderName;
  final String senderRole;
  final String text;
  final String sentAtIso;

  Map<String, dynamic> toJson() => {
        'id': id,
        'roomId': roomId,
        'senderName': senderName,
        'senderRole': senderRole,
        'text': text,
        'sentAtIso': sentAtIso,
      };

  factory ChatMessage.fromJson(Map<String, dynamic> json) => ChatMessage(
        id: json['id'] as String? ?? '',
        roomId: json['roomId'] as String? ?? '',
        senderName: json['senderName'] as String? ?? '',
        senderRole: json['senderRole'] as String? ?? 'Pet Owner',
        text: json['text'] as String? ?? '',
        sentAtIso: json['sentAtIso'] as String? ?? '',
      );
}

class ChatService {
  ChatService._();
  static final ChatService instance = ChatService._();

  static const _storagePrefix = 'pawcare_chat_';
  final StreamController<String> _roomUpdates =
      StreamController<String>.broadcast();

  Stream<String> get updates => _roomUpdates.stream;

  String normalizeRoomId(String raw) => raw
      .trim()
      .toLowerCase()
      .replaceAll(RegExp(r'[^a-z0-9_-]+'), '-');

  Future<List<ChatMessage>> getMessages(String roomId) async {
    final prefs = await SharedPreferences.getInstance();
    final key = '$_storagePrefix${normalizeRoomId(roomId)}';
    final raw = prefs.getString(key);
    if (raw == null || raw.isEmpty) return [];
    final list = jsonDecode(raw) as List<dynamic>;
    return list
        .map((e) => ChatMessage.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<ChatMessage> sendMessage({
    required String roomId,
    required String senderName,
    required String senderRole,
    required String text,
  }) async {
    final normalized = normalizeRoomId(roomId);
    final messages = await getMessages(normalized);
    final message = ChatMessage(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      roomId: normalized,
      senderName: senderName,
      senderRole: senderRole,
      text: text.trim(),
      sentAtIso: DateTime.now().toIso8601String(),
    );
    messages.add(message);

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      '$_storagePrefix$normalized',
      jsonEncode(messages.map((m) => m.toJson()).toList()),
    );
    _roomUpdates.add(normalized);
    return message;
  }
}
