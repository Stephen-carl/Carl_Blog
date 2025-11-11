import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

abstract interface class ConnectionChecker{
  Future<bool> get isConnected;
}

class ConnectionCheckerImpl implements ConnectionChecker {
  // get the internet checker dependency
  final InternetConnection _connectionChecker;

  ConnectionCheckerImpl(this._connectionChecker);

  @override
  Future<bool> get isConnected async => await _connectionChecker.hasInternetAccess;
  
}