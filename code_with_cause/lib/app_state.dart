import 'package:flutter/material.dart';
import '/backend/schema/structs/index.dart';
import '/backend/api_requests/api_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';
import 'dart:convert';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    prefs = await SharedPreferences.getInstance();
    _safeInit(() {
      _userId = prefs.getString('ff_userId') ?? _userId;
    });
    _safeInit(() {
      _sessiontoken = prefs.getString('ff_sessiontoken') ?? _sessiontoken;
    });
    _safeInit(() {
      _events = prefs.getStringList('ff_events')?.map((x) {
            try {
              return jsonDecode(x);
            } catch (e) {
              print("Can't decode persisted json. Error: $e.");
              return {};
            }
          }).toList() ??
          _events;
    });
    _safeInit(() {
      _username = prefs.getString('ff_username') ?? _username;
    });
    _safeInit(() {
      _email = prefs.getString('ff_email') ?? _email;
    });
    _safeInit(() {
      _skills = prefs.getString('ff_skills') ?? _skills;
    });
    _safeInit(() {
      _regEventIds = prefs.getStringList('ff_regEventIds') ?? _regEventIds;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  List<ChatMessageStruct> _chatMessages = [];
  List<ChatMessageStruct> get chatMessages => _chatMessages;
  set chatMessages(List<ChatMessageStruct> value) {
    _chatMessages = value;
  }

  void addToChatMessages(ChatMessageStruct value) {
    chatMessages.add(value);
  }

  void removeFromChatMessages(ChatMessageStruct value) {
    chatMessages.remove(value);
  }

  void removeAtIndexFromChatMessages(int index) {
    chatMessages.removeAt(index);
  }

  void updateChatMessagesAtIndex(
    int index,
    ChatMessageStruct Function(ChatMessageStruct) updateFn,
  ) {
    chatMessages[index] = updateFn(_chatMessages[index]);
  }

  void insertAtIndexInChatMessages(int index, ChatMessageStruct value) {
    chatMessages.insert(index, value);
  }

  String _userId = '';
  String get userId => _userId;
  set userId(String value) {
    _userId = value;
    prefs.setString('ff_userId', value);
  }

  String _sessiontoken = '';
  String get sessiontoken => _sessiontoken;
  set sessiontoken(String value) {
    _sessiontoken = value;
    prefs.setString('ff_sessiontoken', value);
  }

  List<dynamic> _events = [];
  List<dynamic> get events => _events;
  set events(List<dynamic> value) {
    _events = value;
    prefs.setStringList('ff_events', value.map((x) => jsonEncode(x)).toList());
  }

  void addToEvents(dynamic value) {
    events.add(value);
    prefs.setStringList(
        'ff_events', _events.map((x) => jsonEncode(x)).toList());
  }

  void removeFromEvents(dynamic value) {
    events.remove(value);
    prefs.setStringList(
        'ff_events', _events.map((x) => jsonEncode(x)).toList());
  }

  void removeAtIndexFromEvents(int index) {
    events.removeAt(index);
    prefs.setStringList(
        'ff_events', _events.map((x) => jsonEncode(x)).toList());
  }

  void updateEventsAtIndex(
    int index,
    dynamic Function(dynamic) updateFn,
  ) {
    events[index] = updateFn(_events[index]);
    prefs.setStringList(
        'ff_events', _events.map((x) => jsonEncode(x)).toList());
  }

  void insertAtIndexInEvents(int index, dynamic value) {
    events.insert(index, value);
    prefs.setStringList(
        'ff_events', _events.map((x) => jsonEncode(x)).toList());
  }

  String _username = '';
  String get username => _username;
  set username(String value) {
    _username = value;
    prefs.setString('ff_username', value);
  }

  String _email = '';
  String get email => _email;
  set email(String value) {
    _email = value;
    prefs.setString('ff_email', value);
  }

  String _skills = '';
  String get skills => _skills;
  set skills(String value) {
    _skills = value;
    prefs.setString('ff_skills', value);
  }

  List<String> _regEventIds = [];
  List<String> get regEventIds => _regEventIds;
  set regEventIds(List<String> value) {
    _regEventIds = value;
    prefs.setStringList('ff_regEventIds', value);
  }

  void addToRegEventIds(String value) {
    regEventIds.add(value);
    prefs.setStringList('ff_regEventIds', _regEventIds);
  }

  void removeFromRegEventIds(String value) {
    regEventIds.remove(value);
    prefs.setStringList('ff_regEventIds', _regEventIds);
  }

  void removeAtIndexFromRegEventIds(int index) {
    regEventIds.removeAt(index);
    prefs.setStringList('ff_regEventIds', _regEventIds);
  }

  void updateRegEventIdsAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    regEventIds[index] = updateFn(_regEventIds[index]);
    prefs.setStringList('ff_regEventIds', _regEventIds);
  }

  void insertAtIndexInRegEventIds(int index, String value) {
    regEventIds.insert(index, value);
    prefs.setStringList('ff_regEventIds', _regEventIds);
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}
