import 'package:centavizers/screens/Location_Reward/distributed_badge_card.dart';
import 'package:centavizers/screens/Location_Reward/distributed_coins_card.dart';
import 'package:centavizers/screens/Location_Reward/distributed_discount_card.dart';
import 'package:centavizers/utils/globle_export_file.dart';
import 'package:flutter/material.dart';



class LocationRewardScreen extends StatefulWidget {
  const LocationRewardScreen({super.key});

  @override
  _LocationRewardScreenState createState() => _LocationRewardScreenState();
}

class _LocationRewardScreenState extends State<LocationRewardScreen> {
  int _selectedChipIndex = 0;

  static const _rewardTypes = [
    'badge',
    'coin',
    'discount',
  ];

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<DistributedRewardsCubit>().getDistributedRewardsData(type: "badge");
    });
    super.initState();
  }


  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: Column(
        children: [
          _buildFilterChips(),
          Expanded(
            child: _buildContent(_selectedChipIndex),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChips() {
    return Padding(
      padding: const EdgeInsets.all(DimensHelper.dimens_16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: List.generate(
          _rewardTypes.length,
              (index) => _buildChip(
            index: index,
            label: _getLabelName(index),
          ),
        ),
      ),
    );
  }

  Widget _buildChip({required int index, required String label}) {
    final isSelected = _selectedChipIndex == index;

    return Padding(
      padding: const EdgeInsets.only(right: DimensHelper.dimens_14),
      child: GestureDetector(
        onTap: () => _handleChipTap(index),
        child: Chip(
          side: const BorderSide(color: Colors.transparent),
          label: Text(
            label,
            style: const TextStyle(
              fontSize: FontHelper.size_14,
              fontWeight: FontHelper.bold,
            ),
          ),
          backgroundColor: isSelected
              ? ColorHelper.primaryColor
              : ColorHelper.secondaryChipColor,
          labelStyle: TextStyle(
            color: isSelected
                ? ColorHelper.whiteColor
                : ColorHelper.primaryColor,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(DimensHelper.dimens_20),
          ),
        ),
      ),
    );
  }

  String _getLabelName(int index) {
    return switch (index) {
      0 => AppString.badges,
      1 => AppString.coins,
      2 => AppString.discounts,
      _ => throw Exception('Invalid chip index'),
    };
  }

  void _handleChipTap(int index) {
    setState(() => _selectedChipIndex = index);
    // context.read<DistributedRewardsCubit>().getDistributedRewardsData(type: _rewardTypes[index]);
  }
}


  Widget _buildContent(int index) {
    switch (index) {
      case 0:
        return const LocationBadgeCard();
        case 1:
        return const LocationCoinsCard();
        case 2:
        return const LocationDiscountsCard();
      default:
        return Container();
    }
  }



