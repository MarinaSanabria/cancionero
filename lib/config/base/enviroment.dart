import 'package:cancionero/config/base/config_base.dart';
import 'package:cancionero/config/base/config_dev.dart';
import 'package:cancionero/config/base/config_prod.dart';

class Environment {
  static final Environment _instance = Environment._internal();
  factory Environment() => _instance;

  Environment._internal();

  static const current =
      String.fromEnvironment("ENV", defaultValue: Environment.prod);
  static const envFileName = String.fromEnvironment("ENV_FILE",
      defaultValue: "${Environment.prod}.env");

  static const dev = "dev";
  static const prod = "prod";
  static const pathEnvFile = "lib/config/env/$envFileName";

  ConfigBase? _currentConfig;

  ConfigBase _getConfig() {
    _currentConfig ??= _initializeConfig();
    return _currentConfig!;
  }

  ConfigBase _initializeConfig() {
    return current == Environment.prod
        ? ConfigProd()
        : current == Environment.dev
            ? ConfigDev()
            : throw Exception("Environment not recognized");
  }

  String get getEnvFilePath => pathEnvFile;
  ConfigBase get config => _getConfig();
}
