// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class VolunteerStruct extends BaseStruct {
  VolunteerStruct({
    String? name,
    String? email,
    String? password,
    String? skills,
    int? id,
    bool? isLogin,
  })  : _name = name,
        _email = email,
        _password = password,
        _skills = skills,
        _id = id,
        _isLogin = isLogin;

  // "Name" field.
  String? _name;
  String get name => _name ?? 'RC1002';
  set name(String? val) => _name = val;

  bool hasName() => _name != null;

  // "Email" field.
  String? _email;
  String get email => _email ?? 'testrc1002@gmail.com';
  set email(String? val) => _email = val;

  bool hasEmail() => _email != null;

  // "Password" field.
  String? _password;
  String get password => _password ?? 'testrc1002';
  set password(String? val) => _password = val;

  bool hasPassword() => _password != null;

  // "Skills" field.
  String? _skills;
  String get skills => _skills ?? 'teaching and gardening';
  set skills(String? val) => _skills = val;

  bool hasSkills() => _skills != null;

  // "id" field.
  int? _id;
  int get id => _id ?? 0;
  set id(int? val) => _id = val;

  void incrementId(int amount) => id = id + amount;

  bool hasId() => _id != null;

  // "isLogin" field.
  bool? _isLogin;
  bool get isLogin => _isLogin ?? false;
  set isLogin(bool? val) => _isLogin = val;

  bool hasIsLogin() => _isLogin != null;

  static VolunteerStruct fromMap(Map<String, dynamic> data) => VolunteerStruct(
        name: data['Name'] as String?,
        email: data['Email'] as String?,
        password: data['Password'] as String?,
        skills: data['Skills'] as String?,
        id: castToType<int>(data['id']),
        isLogin: data['isLogin'] as bool?,
      );

  static VolunteerStruct? maybeFromMap(dynamic data) => data is Map
      ? VolunteerStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'Name': _name,
        'Email': _email,
        'Password': _password,
        'Skills': _skills,
        'id': _id,
        'isLogin': _isLogin,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'Name': serializeParam(
          _name,
          ParamType.String,
        ),
        'Email': serializeParam(
          _email,
          ParamType.String,
        ),
        'Password': serializeParam(
          _password,
          ParamType.String,
        ),
        'Skills': serializeParam(
          _skills,
          ParamType.String,
        ),
        'id': serializeParam(
          _id,
          ParamType.int,
        ),
        'isLogin': serializeParam(
          _isLogin,
          ParamType.bool,
        ),
      }.withoutNulls;

  static VolunteerStruct fromSerializableMap(Map<String, dynamic> data) =>
      VolunteerStruct(
        name: deserializeParam(
          data['Name'],
          ParamType.String,
          false,
        ),
        email: deserializeParam(
          data['Email'],
          ParamType.String,
          false,
        ),
        password: deserializeParam(
          data['Password'],
          ParamType.String,
          false,
        ),
        skills: deserializeParam(
          data['Skills'],
          ParamType.String,
          false,
        ),
        id: deserializeParam(
          data['id'],
          ParamType.int,
          false,
        ),
        isLogin: deserializeParam(
          data['isLogin'],
          ParamType.bool,
          false,
        ),
      );

  @override
  String toString() => 'VolunteerStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is VolunteerStruct &&
        name == other.name &&
        email == other.email &&
        password == other.password &&
        skills == other.skills &&
        id == other.id &&
        isLogin == other.isLogin;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([name, email, password, skills, id, isLogin]);
}

VolunteerStruct createVolunteerStruct({
  String? name,
  String? email,
  String? password,
  String? skills,
  int? id,
  bool? isLogin,
}) =>
    VolunteerStruct(
      name: name,
      email: email,
      password: password,
      skills: skills,
      id: id,
      isLogin: isLogin,
    );
