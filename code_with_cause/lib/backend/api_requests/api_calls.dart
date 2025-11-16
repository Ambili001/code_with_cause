import 'dart:convert';
import 'dart:typed_data';
import '../schema/structs/index.dart';

import 'package:flutter/foundation.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'api_manager.dart';

export 'api_manager.dart' show ApiCallResponse;

const _kPrivateApiFunctionName = 'ffPrivateApiCall';

/// Start GetUserEventsApiGroup Group Code

class GetUserEventsApiGroupGroup {
  static String getBaseUrl() => 'https://tryzens-ai.app.n8n.cloud';
  static Map<String, String> headers = {};
  static GetEventRegsCall getEventRegsCall = GetEventRegsCall();
}

class GetEventRegsCall {
  Future<ApiCallResponse> call({
    String? userId = '',
    String? sessionToken = '',
  }) async {
    final baseUrl = GetUserEventsApiGroupGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'GetEventRegs',
      apiUrl: '${baseUrl}/webhook-test/events/user',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${sessionToken}',
      },
      params: {
        'userId': "a1gGA00000N8sOAYAZ",
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List<String>? id(dynamic response) => (getJsonField(
        response,
        r'''$.events[:].id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? name(dynamic response) => (getJsonField(
        response,
        r'''$.events[:].name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? description(dynamic response) => (getJsonField(
        response,
        r'''$.events[:].description''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? eventDate(dynamic response) => (getJsonField(
        response,
        r'''$.events[:].eventDate''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List? events(dynamic response) => getJsonField(
        response,
        r'''$.events''',
        true,
      ) as List?;
  List<String>? location(dynamic response) => (getJsonField(
        response,
        r'''$.events[:].location''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? status(dynamic response) => (getJsonField(
        response,
        r'''$.events[:].status''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? displaydate(dynamic response) => (getJsonField(
        response,
        r'''$.events[:].displayDate''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? skills(dynamic response) => (getJsonField(
        response,
        r'''$.events[:].skills''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? reqSkills(dynamic response) => (getJsonField(
        response,
        r'''$.events[:].requiredSkills''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

/// End GetUserEventsApiGroup Group Code

class VounteerCreateCall {
  static Future<ApiCallResponse> call({
    dynamic? volunteerJson,
  }) async {
    final volunteer = _serializeJson(volunteerJson);
    final ffApiRequestBody = '''
${volunteer}''';
    return ApiManager.instance.makeApiCall(
      callName: 'vounteerCreate',
      apiUrl:
          'https://tryzens-ai.app.n8n.cloud/webhook/b4e61130-8034-4573-9bab-301b9015bc3a',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? sessionToken(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$[:].sessionToken''',
      ));
  static String? expiresAt(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].expiresAt''',
      ));
  static String? userId(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].userId''',
      ));
  static String? name(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].name''',
      ));
  static String? skills(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].skills''',
      ));
  static String? displayName(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$[:].displayName''',
      ));
  static bool? success(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$[:].success''',
      ));
  static int? count(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$[:].count''',
      ));
  static List? events(dynamic response) => getJsonField(
        response,
        r'''$[:].events''',
        true,
      ) as List?;
  static List<String>? eventsid(dynamic response) => (getJsonField(
        response,
        r'''$[:].events[:].id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<String>? eventsname(dynamic response) => (getJsonField(
        response,
        r'''$[:].events[:].name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<String>? description(dynamic response) => (getJsonField(
        response,
        r'''$[:].events[:].description''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<String>? eventDate(dynamic response) => (getJsonField(
        response,
        r'''$[:].events[:].eventDate''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<String>? status(dynamic response) => (getJsonField(
        response,
        r'''$[:].events[:].status''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<String>? location(dynamic response) => (getJsonField(
        response,
        r'''$[:].events[:].location''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<String>? requiredSkills(dynamic response) => (getJsonField(
        response,
        r'''$[:].events[:].requiredSkills''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<String>? eventsskills(dynamic response) => (getJsonField(
        response,
        r'''$[:].events[:].skills''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<String>? displayDate(dynamic response) => (getJsonField(
        response,
        r'''$[:].events[:].displayDate''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static String? error(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].error''',
      ));
  static List<bool>? regStatus(dynamic response) => (getJsonField(
        response,
        r'''$[:].events[:].regStatus''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<bool>(x))
          .withoutNulls
          .toList();
  static String? email(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].email''',
      ));
}

class UserLoginCall {
  static Future<ApiCallResponse> call({
    String? email = '',
    String? password = '',
  }) async {
    final ffApiRequestBody = '''
{
  "email": "${escapeStringForJson(email)}",
  "password": "${escapeStringForJson(password)}",
  "isLogin": true
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'userLogin',
      apiUrl:
          'https://tryzens-ai.app.n8n.cloud/webhook/b4e61130-8034-4573-9bab-301b9015bc3a',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? sessionToken(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$[:].sessionToken''',
      ));
  static String? expiresAt(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].expiresAt''',
      ));
  static String? userId(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].userId''',
      ));
  static String? email(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].email''',
      ));
  static String? name(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].name''',
      ));
  static String? skills(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].skills''',
      ));
  static String? displayName(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$[:].displayName''',
      ));
  static bool? success(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$[:].success''',
      ));
  static int? count(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$[:].count''',
      ));
  static List? events(dynamic response) => getJsonField(
        response,
        r'''$[:].events''',
        true,
      ) as List?;
  static List<String>? eventId(dynamic response) => (getJsonField(
        response,
        r'''$[:].events[:].id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<String>? eventName(dynamic response) => (getJsonField(
        response,
        r'''$[:].events[:].name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<String>? description(dynamic response) => (getJsonField(
        response,
        r'''$[:].events[:].description''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<String>? location(dynamic response) => (getJsonField(
        response,
        r'''$[:].events[:].location''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<String>? eventDate(dynamic response) => (getJsonField(
        response,
        r'''$[:].events[:].eventDate''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<String>? status(dynamic response) => (getJsonField(
        response,
        r'''$[:].events[:].status''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<String>? displayDate(dynamic response) => (getJsonField(
        response,
        r'''$[:].events[:].displayDate''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<String>? requiredSkills(dynamic response) => (getJsonField(
        response,
        r'''$[:].events[:].requiredSkills''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<bool>? regStatus(dynamic response) => (getJsonField(
        response,
        r'''$[:].events[:].regStatus''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<bool>(x))
          .withoutNulls
          .toList();
}

class EventRegistrationCall {
  static Future<ApiCallResponse> call({
    dynamic? eventRegsJson,
  }) async {
    final eventRegs = _serializeJson(eventRegsJson);
    final ffApiRequestBody = '''
${eventRegs}''';
    return ApiManager.instance.makeApiCall(
      callName: 'EventRegistration',
      apiUrl:
          'https://tryzens-ai.app.n8n.cloud/webhook/cd9c6650-48a9-4cfc-842b-94b4fad2916d',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static bool? success(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.success''',
      ));
  static String? id(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.id''',
      ));
}

class ApiPagingParams {
  int nextPageNumber = 0;
  int numItems = 0;
  dynamic lastResponse;

  ApiPagingParams({
    required this.nextPageNumber,
    required this.numItems,
    required this.lastResponse,
  });

  @override
  String toString() =>
      'PagingParams(nextPageNumber: $nextPageNumber, numItems: $numItems, lastResponse: $lastResponse,)';
}

String _toEncodable(dynamic item) {
  return item;
}

String _serializeList(List? list) {
  list ??= <String>[];
  try {
    return json.encode(list, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("List serialization failed. Returning empty list.");
    }
    return '[]';
  }
}

String _serializeJson(dynamic jsonVar, [bool isList = false]) {
  jsonVar ??= (isList ? [] : {});
  try {
    return json.encode(jsonVar, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("Json serialization failed. Returning empty json.");
    }
    return isList ? '[]' : '{}';
  }
}

String? escapeStringForJson(String? input) {
  if (input == null) {
    return null;
  }
  return input
      .replaceAll('\\', '\\\\')
      .replaceAll('"', '\\"')
      .replaceAll('\n', '\\n')
      .replaceAll('\t', '\\t');
}
