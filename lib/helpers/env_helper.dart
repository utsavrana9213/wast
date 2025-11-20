import '../flavor_config/flavor_config.dart';

class EnvHelper {
  EnvHelper._();
  static final EnvHelper instance = EnvHelper._();
  factory EnvHelper (){return instance;}


  static String baseUrl = AppEnvironment.baseUrl;
  static  String imageUrlBaseUrl = '${AppEnvironment.baseUrl}/files/';
}