
import 'package:centavizers/models/wallet_model/store_listing_model.dart';
import 'package:centavizers/utils/globle_export_file.dart';
import 'drop_down_state.dart';

class DropdownCubit extends Cubit<DropdownState> {
  final List<Brand> dropLists;
  DropdownCubit(this.dropLists) : super(DropdownState(
    selectedValue: dropLists.isNotEmpty ? dropLists.first.value : null,
  ));

  void selectValue(String? newValue) {
    emit(state.copyWith(selectedValue: newValue));
  }
}



//-----list and model----


// class DropList {
//   final String dropListCode;
//   final String name;
//
//   DropList({required this.dropListCode, required this.name});
// }
// List<DropList> getDropLists = [
//   DropList(dropListCode: '01', name: 'one'),
//   DropList(dropListCode: '02', name: 'two'),
//   DropList(dropListCode: '03', name: 'three'),
//   DropList(dropListCode: '04', name: 'four'),
//   DropList(dropListCode: '05', name: 'five'),
//   DropList(dropListCode: '06', name: 'six'),
//   DropList(dropListCode: '07', name: 'seven'),
//   DropList(dropListCode: '08', name: 'eight'),
//   DropList(dropListCode: '09', name: 'nine'),
//   DropList(dropListCode: '10', name: 'ten'),
//   DropList(dropListCode: '11', name: 'eleven'),
//   DropList(dropListCode: '12', name: 'twelve'),
//   DropList(dropListCode: '13', name: 'thirteen'),
//   DropList(dropListCode: '14', name: 'fourteen'),
//   DropList(dropListCode: '15', name: 'fifteen'),
//   DropList(dropListCode: '16', name: 'sixteen'),
//   DropList(dropListCode: '17', name: 'seventeen'),
//   DropList(dropListCode: '18', name: 'eighteen'),
//   DropList(dropListCode: '19', name: 'nineteen'),
//   DropList(dropListCode: '20', name: 'twenty'),
// ];
