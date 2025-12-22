import 'package:cancionero/config/base/config_base.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cancionero/config/firebase/firebase_options_prod.dart';

class ConfigProd implements ConfigBase {
  @override
  FirebaseOptions get firebaseOptions => DefaultFirebaseOptions.currentPlatform;
}
