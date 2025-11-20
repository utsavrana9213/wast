// import 'package:centavizers/helpers/storage_helper.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../utils/connectivity.dart';
import '../../helpers/string_helper.dart';
import '../../network_manager/rest_client.dart';
import '../../utils/toast_message.dart';
import 'upcoming_challenges_state.dart';

class UpcomingChallengesCubit extends Cubit<UpcomingChallengesState> {
  UpcomingChallengesCubit() : super(UpcomingChallengesInitial());

  Future<void> getUpcomingChallengesData() async {
    if (!await isNetworkAvailable()) {
      toastMessage(AppString.connectYourInternet);
      emit(UpcomingChallengesError());
      return;
    }

    emit(UpcomingChallengesLoading());

    try {
      final value = await RestClient.getUpcomingChallenge();
      final homeBanners = await RestClient.getHomeBanners();

      if (value.success == true && homeBanners.success == true) {
        emit(UpcomingChallengesLoaded(value, homeBanners));
      } else if (value.success == true) {
        emit(UpcomingChallengesLoaded(value, null));
      } else {
        emit(UpcomingChallengesError());
      }
    } catch (error) {
      emit(UpcomingChallengesError());
    }
    }

    getHomeBanners() async{
      if (!await isNetworkAvailable()) {
        toastMessage(AppString.connectYourInternet);
        return;
      }

      emit(UpcomingChallengesLoading());

      try{
        final value = await RestClient.getHomeBanners();

        if(value.success == true){
          emit(HomeBannerLoadedState(homeBanners: value));
        }else {
          emit(UpcomingChallengesError());
        }

      }catch(e){
        emit(UpcomingChallengesError());

      }

    }
}



//class UpcomingChallengesCubit extends Cubit<UpcomingChallengesState> {
//   UpcomingChallengesCubit() : super(UpcomingChallengesInitial());
//
//   Future<void> getUpcomingChallengesData() async {
//     emit(UpcomingChallengesLoading());
//
//     if (await isNetworkAvailable()) {
//       // toastMessage(AppString.connectYourInternet);
//       //   return;
//       // }
//
//       try {
//         final value = await RestClient.getUpcomingChallenge();
//         if (value.success == true) {
//           emit(UpcomingChallengesLoaded(value));
//           await StorageHelper().cacheUpcomingChallenges(value);
//         }
//         else {
//           emit(UpcomingChallengesError());
//         }
//       } catch (error) {
//         emit(UpcomingChallengesError());
//       }
//     } else {
//       // No internet, try to load from cache
//       final cachedData = await StorageHelper().loadCachedUpcomingChallenges();
//       if (cachedData != null) {
//         emit(UpcomingChallengesLoaded(cachedData));
//         toastMessage("showing local storage data.");
//       } else {
//         emit(UpcomingChallengesError());
//         toastMessage(AppString.connectYourInternet);
//       }
//     }
//   }
// }