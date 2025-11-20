
import 'package:flutter/material.dart';
import '../screens/map_screen/map_screen.dart';
import '../utils/globle_export_file.dart';

void mapDialog(BuildContext context, {List<Location>? locations}) {
  Dialog fancyDialog = Dialog(
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(10.0),
    ),
    backgroundColor: Colors.transparent,
    child: Stack(
      children: [
        AlertDialog(
          insetPadding: const EdgeInsets.symmetric(vertical: DimensHelper.dimens_10),
          contentPadding: const EdgeInsets.all(DimensHelper.dimens_8),
          elevation: 0.0,
          backgroundColor: ColorHelper.whiteColor,
          content: MapDialogContent(locations: locations),
        ),
        Align(
          alignment: const Alignment(0.8, -0.65),
          child: GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              padding: const EdgeInsets.all(DimensHelper.dimens_6),
              decoration: BoxDecoration(
                color: ColorHelper.secondaryColor,
                borderRadius: BorderRadius.circular(DimensHelper.dimens_10),
              ),
              child: const Icon(Icons.close, size: DimensHelper.dimens_34, color: Colors.white),
            ),
          ),
        ),
      ],
    ),
  );
  showDialog(context: context, builder: (BuildContext context) => fancyDialog);
}



void showCupertinoMapSheet(BuildContext context, List<Location> locations) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    enableDrag: false,
    backgroundColor: Colors.transparent,
    builder: (context) {
      return Stack(
        children: [
          DraggableScrollableSheet(
            initialChildSize: 0.5,
            minChildSize: 0.3,
            maxChildSize: 0.9,
            builder: (context, scrollController) {
              return Container(
                decoration: BoxDecoration(
                  color: CupertinoColors.systemBackground.resolveFrom(context),
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 10,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // Drag handle
                    Container(
                      width: 40,
                      height: 5,
                      margin: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color: CupertinoColors.systemGrey3.resolveFrom(context),
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                    Expanded(
                      child: MapDialogContent(locations: locations),
                    ),
                  ],
                ),
              );
            },
          ),
          Align(
            alignment: const Alignment(0.8, -0.0),
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                padding: const EdgeInsets.all(DimensHelper.dimens_6),
                decoration: BoxDecoration(
                  color: ColorHelper.secondaryColor,
                  borderRadius: BorderRadius.circular(DimensHelper.dimens_10),
                ),
                child: const Icon(Icons.close, size: DimensHelper.dimens_34, color: Colors.white),
              ),
            ),
          ),

        ],
      );
    },
  );
}


