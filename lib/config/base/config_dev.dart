import 'package:cancionero/config/base/config_base.dart';
import 'package:cancionero/config/firebase/firebase_options_dev.dart';
import 'package:firebase_core/firebase_core.dart';

class ConfigDev implements ConfigBase {
  @override
  FirebaseOptions get firebaseOptions => DefaultFirebaseOptions.currentPlatform;
}
