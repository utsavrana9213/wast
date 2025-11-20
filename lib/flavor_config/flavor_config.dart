enum Environment {dev, prod}

abstract class AppEnvironment {

  static late String baseUrl;
  static late Environment _environment;
  static Environment get environment => _environment;

  static setUpEnv(Environment env){
    _environment = env;

    switch (env){

      case Environment.prod:
         // baseUrl = 'https://centavizer-backend.xicomtechnologies.com';
         baseUrl = 'https://api.centavizer.com';
        break;

      case Environment.dev:
        // baseUrl = 'https://centavizer-backend.xicomtechnologies.com';
        baseUrl = 'https://api.centavizer.com';
        break;

      default:
        baseUrl = "";
        break;
    }
  }
}