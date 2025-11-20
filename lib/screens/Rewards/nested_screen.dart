import 'package:centavizers/screens/Location_Reward/distributed_reward_screen.dart';
import 'package:centavizers/utils/globle_export_file.dart';
import 'package:flutter/material.dart';

class NestedRewardState {
  final bool isLocationSelected;
  NestedRewardState(this.isLocationSelected);
}

class NestedRewardCubit extends Cubit<NestedRewardState> {
  NestedRewardCubit() : super(NestedRewardState(false));

  void toggleReward(bool isLocationSelected) {
    emit(NestedRewardState(isLocationSelected));
  }
}

class NestedRewardScreen extends StatelessWidget {
  const NestedRewardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return BlocProvider(
      create: (context) => NestedRewardCubit(),
      child: BlocBuilder<NestedRewardCubit, NestedRewardState>(
        builder: (context, state) {
          return Column(
            children: [
              Card(
                elevation: 3,
                margin: const EdgeInsets.only(
                  left: DimensHelper.dimens_18,
                  right: DimensHelper.dimens_18,
                  top: DimensHelper.dimens_20,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(DimensHelper.dimens_20),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: DimensHelper.dimens_8,
                    horizontal: DimensHelper.dimens_20,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: Text(
                          "Challenge rewards",
                          textAlign: TextAlign.start,
                          style: theme.textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: state.isLocationSelected
                                ? ColorHelper.primaryColor
                                : ColorHelper.unusedColor,
                          ),
                        ),
                      ),
                      Switch(
                        value: state.isLocationSelected,
                        activeTrackColor: ColorHelper.primaryColor,
                        onChanged: (bool value) {context.read<NestedRewardCubit>().toggleReward(value);},
                      ),
                      Flexible(
                        child: Text(
                          "Location rewards",
                          textAlign: TextAlign.end,
                          style: theme.textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: !state.isLocationSelected
                                ? ColorHelper.primaryColor
                                : ColorHelper.unusedColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: DimensHelper.dimens_14),
              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  transitionBuilder: (child, animation) =>
                      FadeTransition(opacity: animation, child: child),
                  child: state.isLocationSelected
                      ? const LocationRewardScreen(key: ValueKey('location'))
                      : const RewardScreen(key: ValueKey('challenge')),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}



