import 'package:centavizers/models/home_model/home_banners.dart';
import 'package:flutter/foundation.dart';
import '../../models/home_model/upcoming_challenge_model.dart';

@immutable
sealed class UpcomingChallengesState {}

final class UpcomingChallengesInitial extends UpcomingChallengesState {}

final class UpcomingChallengesLoading extends UpcomingChallengesState {}

final class UpcomingChallengesLoaded extends UpcomingChallengesState {
  final UpcomingChallengeModel upcomingChallengeModel;
  final HomeBanners? homeBanners;
  UpcomingChallengesLoaded(this.upcomingChallengeModel, this.homeBanners);
}

final class HomeBannerLoadedState extends UpcomingChallengesState{
  final HomeBanners? homeBanners;
  HomeBannerLoadedState({required this.homeBanners});
}

final class UpcomingChallengesError extends UpcomingChallengesState {}

