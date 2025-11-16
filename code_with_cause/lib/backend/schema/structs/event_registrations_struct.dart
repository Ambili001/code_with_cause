// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class EventRegistrationsStruct extends BaseStruct {
  EventRegistrationsStruct({
    String? profileId,
    String? eventId,
    String? status,
    String? email,
    String? username,
    String? eventname,
    String? eventdate,
    String? location,
    String? id,
  })  : _profileId = profileId,
        _eventId = eventId,
        _status = status,
        _email = email,
        _username = username,
        _eventname = eventname,
        _eventdate = eventdate,
        _location = location,
        _id = id;

  // "profile_id" field.
  String? _profileId;
  String get profileId => _profileId ?? 'a1gGA00000N8tduYAB';
  set profileId(String? val) => _profileId = val;

  bool hasProfileId() => _profileId != null;

  // "event_id" field.
  String? _eventId;
  String get eventId => _eventId ?? 'a1kGA00000822dBYAQ';
  set eventId(String? val) => _eventId = val;

  bool hasEventId() => _eventId != null;

  // "status" field.
  String? _status;
  String get status => _status ?? 'Registered';
  set status(String? val) => _status = val;

  bool hasStatus() => _status != null;

  // "email" field.
  String? _email;
  String get email => _email ?? 'nicemol.johns@tryzens.com';
  set email(String? val) => _email = val;

  bool hasEmail() => _email != null;

  // "username" field.
  String? _username;
  String get username => _username ?? 'Volunteer1234';
  set username(String? val) => _username = val;

  bool hasUsername() => _username != null;

  // "eventname" field.
  String? _eventname;
  String get eventname => _eventname ?? '';
  set eventname(String? val) => _eventname = val;

  bool hasEventname() => _eventname != null;

  // "eventdate" field.
  String? _eventdate;
  String get eventdate => _eventdate ?? '';
  set eventdate(String? val) => _eventdate = val;

  bool hasEventdate() => _eventdate != null;

  // "location" field.
  String? _location;
  String get location => _location ?? '';
  set location(String? val) => _location = val;

  bool hasLocation() => _location != null;

  // "Id" field.
  String? _id;
  String get id => _id ?? '';
  set id(String? val) => _id = val;

  bool hasId() => _id != null;

  static EventRegistrationsStruct fromMap(Map<String, dynamic> data) =>
      EventRegistrationsStruct(
        profileId: data['profile_id'] as String?,
        eventId: data['event_id'] as String?,
        status: data['status'] as String?,
        email: data['email'] as String?,
        username: data['username'] as String?,
        eventname: data['eventname'] as String?,
        eventdate: data['eventdate'] as String?,
        location: data['location'] as String?,
        id: data['Id'] as String?,
      );

  static EventRegistrationsStruct? maybeFromMap(dynamic data) => data is Map
      ? EventRegistrationsStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'profile_id': _profileId,
        'event_id': _eventId,
        'status': _status,
        'email': _email,
        'username': _username,
        'eventname': _eventname,
        'eventdate': _eventdate,
        'location': _location,
        'Id': _id,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'profile_id': serializeParam(
          _profileId,
          ParamType.String,
        ),
        'event_id': serializeParam(
          _eventId,
          ParamType.String,
        ),
        'status': serializeParam(
          _status,
          ParamType.String,
        ),
        'email': serializeParam(
          _email,
          ParamType.String,
        ),
        'username': serializeParam(
          _username,
          ParamType.String,
        ),
        'eventname': serializeParam(
          _eventname,
          ParamType.String,
        ),
        'eventdate': serializeParam(
          _eventdate,
          ParamType.String,
        ),
        'location': serializeParam(
          _location,
          ParamType.String,
        ),
        'Id': serializeParam(
          _id,
          ParamType.String,
        ),
      }.withoutNulls;

  static EventRegistrationsStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      EventRegistrationsStruct(
        profileId: deserializeParam(
          data['profile_id'],
          ParamType.String,
          false,
        ),
        eventId: deserializeParam(
          data['event_id'],
          ParamType.String,
          false,
        ),
        status: deserializeParam(
          data['status'],
          ParamType.String,
          false,
        ),
        email: deserializeParam(
          data['email'],
          ParamType.String,
          false,
        ),
        username: deserializeParam(
          data['username'],
          ParamType.String,
          false,
        ),
        eventname: deserializeParam(
          data['eventname'],
          ParamType.String,
          false,
        ),
        eventdate: deserializeParam(
          data['eventdate'],
          ParamType.String,
          false,
        ),
        location: deserializeParam(
          data['location'],
          ParamType.String,
          false,
        ),
        id: deserializeParam(
          data['Id'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'EventRegistrationsStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is EventRegistrationsStruct &&
        profileId == other.profileId &&
        eventId == other.eventId &&
        status == other.status &&
        email == other.email &&
        username == other.username &&
        eventname == other.eventname &&
        eventdate == other.eventdate &&
        location == other.location &&
        id == other.id;
  }

  @override
  int get hashCode => const ListEquality().hash([
        profileId,
        eventId,
        status,
        email,
        username,
        eventname,
        eventdate,
        location,
        id
      ]);
}

EventRegistrationsStruct createEventRegistrationsStruct({
  String? profileId,
  String? eventId,
  String? status,
  String? email,
  String? username,
  String? eventname,
  String? eventdate,
  String? location,
  String? id,
}) =>
    EventRegistrationsStruct(
      profileId: profileId,
      eventId: eventId,
      status: status,
      email: email,
      username: username,
      eventname: eventname,
      eventdate: eventdate,
      location: location,
      id: id,
    );
