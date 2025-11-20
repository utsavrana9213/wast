import 'package:flutter/cupertino.dart';
import '../main_common.dart';
import 'flavor_config.dart';

 main () async{
 WidgetsFlutterBinding.ensureInitialized();
 AppEnvironment.setUpEnv(Environment.dev);
 mainCommon();
}