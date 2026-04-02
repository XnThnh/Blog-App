
import 'package:flutter/cupertino.dart';

import '../../entity/user.dart';

@immutable
sealed class AppUserState{}

final class AppUserStateInitial extends AppUserState{}


final class AppUserLoggedIn extends AppUserState{
  final User user;
  AppUserLoggedIn(this.user);
}
