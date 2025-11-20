// import 'package:jiffy/jiffy.dart';
//
// String dateFormat (String date) {
//   try{
//     //"createdAt": "2024-02-20T06:06:46.324Z",
//     List<String> upcomingDate = date.split('T');
//     List<String> splitDate = upcomingDate[0].split('-');
//
//     String updatedFormat = Jiffy.parseFromMap({
//       Unit.year: int.parse(splitDate[0]),
//       Unit.month: int.parse(splitDate[1]),
//       Unit.day: int.parse(splitDate[2]),
//     }).format(
//         pattern: 'do, MMM yyyy');
//     return updatedFormat;
//   }catch (e){
//     return "";
//   }
// }
//
//
// String dateInDaysFromNow (String date) {
//   try {
//     //"createdAt": "2024-02-20T06:06:46.324Z",
//     List<String> upcomingDate = date.split('T');
//     List<String> splitDate = upcomingDate[0].split('-');
//
//     String days = Jiffy.parse('${splitDate[0]}/${splitDate[1]}/${splitDate[2]}').fromNow();
//     return days;
//   }catch (e){
//     return "";
//   }
// }
//
//
// String myOrderDateFormat (String date) {
//   try{
//     //"createdAt": "2024-02-20T06:06:46.324Z",
//     List<String> upcomingDate = date.split('T');
//     List<String> splitDate = upcomingDate[0].split('-');
//
//     String updatedFormat = Jiffy.parseFromMap({
//       Unit.year: int.parse(splitDate[0]),
//       Unit.month: int.parse(splitDate[1]),
//       Unit.day: int.parse(splitDate[2]),
//     }).format(
//         pattern: 'do, MMM');
//     return updatedFormat;
//   }catch (e){
//     return "";
//   }
// }