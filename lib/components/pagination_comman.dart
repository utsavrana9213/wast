import 'package:centavizers/utils/globle_export_file.dart';

Widget paginationStatus (PaginationModel paginationModel, BuildContext context) {
  if(paginationModel.loadingMore == true){
    return SizedBox(height: DimensHelper.dimens_40,width: DimensHelper.dimens_40, child: cirProIndicator(DimensHelper.dimens_30, color: ColorHelper.primaryColor, ));

  }else if (paginationModel.errorDuringLoadingMore == true){
    return  const Text(AppString.somethingWentWrong,
        style: TextStyle(color: ColorHelper.blackColor, fontWeight: FontHelper.regular, fontSize: FontHelper.size_16));

  }else if(paginationModel.fetchedAll == true){
    return const SizedBox();

  } else {
    return const SizedBox();
  }
}




class PaginationModel {
  bool? loadingMore;
  bool? errorDuringLoadingMore;
  bool? fetchedAll;

  PaginationModel(
      {this.loadingMore = false,
        this.errorDuringLoadingMore = false,
        this.fetchedAll = false});

  PaginationModel.fromJson(Map<String, dynamic> json) {
    loadingMore = json['loadingMore'];
    errorDuringLoadingMore = json['errorDuringLoadingMore'];
    fetchedAll = json['fetchedAll'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['loadingMore'] = loadingMore;
    data['errorDuringLoadingMore'] = errorDuringLoadingMore;
    data['fetchedAll'] = fetchedAll;
    return data;
  }
}
