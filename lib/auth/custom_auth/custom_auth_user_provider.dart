import 'package:rxdart/rxdart.dart';

import 'custom_auth_manager.dart';

class OxiRcAuthUser {
  OxiRcAuthUser({required this.loggedIn, this.uid});

  bool loggedIn;
  String? uid;
}

/// Generates a stream of the authenticated user.
BehaviorSubject<OxiRcAuthUser> oxiRcAuthUserSubject =
    BehaviorSubject.seeded(OxiRcAuthUser(loggedIn: false));
Stream<OxiRcAuthUser> oxiRcAuthUserStream() =>
    oxiRcAuthUserSubject.asBroadcastStream().map((user) => currentUser = user);
