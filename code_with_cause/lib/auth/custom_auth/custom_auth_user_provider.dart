import 'package:rxdart/rxdart.dart';

import '/backend/schema/structs/index.dart';
import 'custom_auth_manager.dart';

class CodeWithCauseAuthUser {
  CodeWithCauseAuthUser({
    required this.loggedIn,
    this.uid,
    this.userData,
  });

  bool loggedIn;
  String? uid;
  VolunteerStruct? userData;
}

/// Generates a stream of the authenticated user.
BehaviorSubject<CodeWithCauseAuthUser> codeWithCauseAuthUserSubject =
    BehaviorSubject.seeded(CodeWithCauseAuthUser(loggedIn: false));
Stream<CodeWithCauseAuthUser> codeWithCauseAuthUserStream() =>
    codeWithCauseAuthUserSubject
        .asBroadcastStream()
        .map((user) => currentUser = user);
