import '/auth/custom_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pages/chat_bot/chat_bot_widget.dart';
import 'dart:ui';
import '/index.dart';
import 'chat_bot_page_widget.dart' show ChatBotPageWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ChatBotPageModel extends FlutterFlowModel<ChatBotPageWidget> {
  ///  Local state fields for this page.

  EventRegistrationsStruct? events;
  void updateEventsStruct(Function(EventRegistrationsStruct) updateFn) {
    updateFn(events ??= EventRegistrationsStruct());
  }

  List<String> name = [];
  void addToName(String item) => name.add(item);
  void removeFromName(String item) => name.remove(item);
  void removeAtIndexFromName(int index) => name.removeAt(index);
  void insertAtIndexInName(int index, String item) => name.insert(index, item);
  void updateNameAtIndex(int index, Function(String) updateFn) =>
      name[index] = updateFn(name[index]);

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (EventRegistration)] action in Button widget.
  ApiCallResponse? apiResultzrh;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
