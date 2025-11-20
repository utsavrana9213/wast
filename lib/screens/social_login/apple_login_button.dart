import 'package:centavizers/cubits/social_sigin/social_apple_sign_in_cubit.dart';
import 'package:centavizers/utils/globle_export_file.dart';

class AppleLogInButton extends StatelessWidget {
  final title;
  const AppleLogInButton({super.key, this.title});

  @override
  Widget build(BuildContext context) {
    if(Platform.isIOS){
      return BlocProvider(
        create: (BuildContext context) => SocialAppleSignInCubit(),
        child: BlocConsumer<SocialAppleSignInCubit, SocialAppleSignInState>(
            listener: (context, state)async{
              // if(state is SocialGoogleSigInLoaded){
              //   await GoogleSignIn().signOut();
              // }
            },
            builder: (context, state) {
              return ImageButton(
                  onPress: (){
                    context.read<SocialAppleSignInCubit>().socialAppleSignIn(context: context);
                  },
                  child:
                  state is SocialAppleSignInLoading?
                  loadingButton(color: ColorHelper.primaryColor):
                   Row(
                     crossAxisAlignment: CrossAxisAlignment.center,
                     mainAxisSize: MainAxisSize.min,
                     children: [
                       Image.asset(AppImages.appleIcon,height: DimensHelper.dimens_30,),
                       const SizedBox(width: DimensHelper.dimens_20),
                        Text(title ?? AppString.withApple,
                         style:  const TextStyle(color: ColorHelper.black,
                             fontWeight: FontHelper.regular,
                             fontSize: FontHelper.size_16),),
                     ]
                   )
              );
            }
        ),
      );
    }else{
      return const SizedBox();
    }

  }
}
