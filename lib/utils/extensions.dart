extension ExtendedString on String{
  // (<member definition>)*


  // bool get isValidEmail {
  //   Pattern pattern =
  //       r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$';
  //   RegExp regex = RegExp(pattern.toString());
  //   return regex.hasMatch(this);
  // }


  String get capsFirst{
    return "${this[0].toUpperCase()}${substring(1)}";
  }
}





