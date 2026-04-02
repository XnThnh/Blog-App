import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

abstract class InternetChecker {
  Future<bool> get isConnected;
}

class InternetCheckImpl implements InternetChecker {
  final InternetConnection internetConnection;

  InternetCheckImpl(this.internetConnection);

  @override
  Future<bool> get isConnected async =>
      await internetConnection.hasInternetAccess;
}
