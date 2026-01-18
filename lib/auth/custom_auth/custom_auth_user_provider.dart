import 'package:rxdart/rxdart.dart';

import 'custom_auth_manager.dart';

class RcOxiAuthUser {
  RcOxiAuthUser({required this.loggedIn, this.uid});

  bool loggedIn;
  String? uid;
}

/// Generates a stream of the authenticated user.
BehaviorSubject<RcOxiAuthUser> rcOxiAuthUserSubject =
    BehaviorSubject.seeded(RcOxiAuthUser(loggedIn: false));
Stream<RcOxiAuthUser> rcOxiAuthUserStream() =>
    rcOxiAuthUserSubject.asBroadcastStream().map((user) => currentUser = user);
