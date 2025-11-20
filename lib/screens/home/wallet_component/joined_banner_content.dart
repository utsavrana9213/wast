import 'package:centavizers/utils/globle_export_file.dart';

import '../../../models/challenges/joined_challenege_model.dart';



Widget buildJoinedBannerContent(BuildContext context, {String? title, String? days, String? tags, int? counts, List<UserProfile>? profileList}) {
  return Align(
    alignment: Alignment.topLeft,
    child: Padding(
      padding: EdgeInsets.symmetric(horizontal: context.globalSize.width / DimensHelper.dimens_20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Visibility(
            visible: (tags != null && tags.isNotEmpty),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(DimensHelper.dimens_16),
                color: ColorHelper.chipsColor,
              ),
              padding: const EdgeInsets.symmetric(horizontal: DimensHelper.dimens_10, vertical: DimensHelper.dimens_6),
              margin: const EdgeInsets.symmetric(vertical: DimensHelper.dimens_10),
              child: Text(
                tags ?? "",
                style: const TextStyle(fontSize: DimensHelper.dimens_12, color: ColorHelper.whiteColor, fontWeight: FontHelper.medium2),
              ),
            ),
          ),
          Text(
            title ?? AppString.mileChallenge,
            maxLines: 1,
            style: const TextStyle(
              color: ColorHelper.whiteColor,
              fontSize: FontHelper.size_20,
              fontWeight: FontHelper.bold,
            ),
          ),
          const SizedBox(height: DimensHelper.dimens_4),
          Text(
            days ?? '',
            style: const TextStyle(
              color: ColorHelper.whiteColor,
              fontSize: FontHelper.size_12,
              fontWeight: FontHelper.regular,
            ),
          ),
          SizedBox(height: context.globalSize.height / DimensHelper.dimens_60),
          counts == 0
              ? SizedBox(height: context.globalSize.height / DimensHelper.dimens_30)
              : ProfileChallengeImageList(counts: counts, profileList: profileList),
        ],
      ),
    ),
  );
}

class ProfileChallengeImageList extends StatelessWidget {
  final int? counts;
  final List<UserProfile>? profileList;

  const ProfileChallengeImageList({super.key, this.counts, this.profileList});

  static const int _imageCount = 4;
  static const double _imageOverlap = -10.0;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _buildImageList(context),
        _buildParticipantsCount(counts: counts),
      ],
    );
  }

  Flexible _buildImageList(BuildContext context) {
    return Flexible(
      child: SizedBox(
        width: context.globalSize.width / DimensHelper.dimens_4,
        height: context.globalSize.height / DimensHelper.dimens_30,
        child: ListView.builder(
          physics: const NeverScrollableScrollPhysics(),
          scrollDirection: Axis.horizontal,
          itemCount: profileList?.length ?? _imageCount,
          itemExtent: 30,
          itemBuilder: (context, index) {
            final profile = profileList?[index];
            var imageUrl = profile?.profilePic ?? "";
            return Transform.translate(
              offset: Offset(index * _imageOverlap, 0),
              child: imageUrl.isNotEmpty
                  ? profileCacheImage(imageUrl: imageUrl)
                  : customAssetImage(
                bgColor: ColorHelper.primaryColor,
                imgName: AppImages.userProfileIcon,
                height: MediaQuery.of(context).size.height / 20,
              ),
            );
          },
        ),
      ),
    );
  }

  Flexible _buildParticipantsCount({int? counts}) {
    return Flexible(
      child: Text(
        counts?.toString() ?? '0',
        style: const TextStyle(
          color: ColorHelper.whiteColor,
          fontSize: FontHelper.size_12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

