import 'package:flutter/material.dart';
import '../../utils/globle_export_file.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;



  @override
  void initState() {
    super.initState();
    UserAuthenticationApis().getId();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeIn),
    );
    _slideAnimation = Tween<Offset>(begin: const Offset(0, 0.2), end: Offset.zero).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
    _controller.forward();
  }

  @override
  void dispose() {
  _controller.dispose();
  fullNameFocusNode.dispose();
  super.dispose();
  }



  final TextEditingController fullNameController = TextEditingController();
  final FocusNode fullNameFocusNode = FocusNode();
  final TextEditingController emailController = TextEditingController();
  final FocusNode emailFocusNode = FocusNode();
  final TextEditingController passwordController = TextEditingController();
  final FocusNode passwordFocusNode = FocusNode();
  final TextEditingController phoneController =  TextEditingController();
  // MaskedTextController(mask: "000-000-0000");
  final FocusNode phoneFocusNode = FocusNode();

  final _formKey = GlobalKey<FormState>();


  // final FlCountryCodePicker flCountryCodePicker = const FlCountryCodePicker();

  @override
  Widget build(BuildContext context) {
    fullNameFocusNode.addListener(() {
      setState(() {});
    });
    

    return Scaffold(
        appBar: AppBar(
          leading: const BackButtonWidget()

        ),
        body:Form(
          key: _formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: DimensHelper.dimens_20),
            child: Column(
             // crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                SizedBox(height: context.globalSize.height/DimensHelper.dimens_60),
                FadeTransition(
                  opacity: _fadeAnimation,
                  child: buildSplashImage()
                ),

                SizedBox(height: context.globalSize.height/DimensHelper.dimens_60),


                const Text(AppString.signUp,
                  style: TextStyle(color: ColorHelper.primaryColor,
                      fontSize: FontHelper.size_28,
                      fontWeight: FontHelper.bold)
                ),



                SizedBox(height: context.globalSize.height/DimensHelper.dimens_30),

                SlideTransition(
                  position: _slideAnimation,
                  child: customAssetImage(imgName:AppImages.signUpPageImage,
                    height: context.globalSize.height/DimensHelper.dimens_3,
                    // decoration: BoxDecoration(borderRadius: BorderRadius.circular(DimensHelper.dimens_10))
                  ),
                ),


                Padding(
                  padding:  EdgeInsets.symmetric(
                      horizontal: context.globalSize.width/DimensHelper.dimens_20,
                      vertical: context.globalSize.height/DimensHelper.dimens_40
                  ),
                  child:  SlideTransition(
                    position: _slideAnimation,
                    child: Column(
                      children: [

                        // signUpButton(),

                        // SizedBox(height: context.globalSize.height/DimensHelper.dimens_40),



                        SizedBox(height: context.globalSize.height/DimensHelper.dimens_40),


                        const GoogleLogInButton (title: AppString.upWithGoogle),

                        SizedBox(height: context.globalSize.height/DimensHelper.dimens_40),

                        Row(
                          children: [
                            Expanded(child: Container(height: 2,
                              color: ColorHelper.grey300,
                              margin: const EdgeInsets.only(
                                  right: DimensHelper.dimens_8),)),
                            const Text(AppString.or, style: TextStyle(
                                color: ColorHelper.primaryColor,
                                fontSize: FontHelper.size_14,
                                fontWeight: FontHelper.regular),),
                            Expanded(child: Container(height: 2,
                              color: ColorHelper.grey300,
                              margin: const EdgeInsets.only(left: DimensHelper.dimens_8),)),
                          ],
                        ),

                        const AppleLogInButton(title: AppString.upWithApple),


                        SizedBox(height: context.globalSize.height/DimensHelper.dimens_40),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text(AppString.haveAnAccount, style: TextStyle(
                                color: ColorHelper.black,
                                fontWeight: FontHelper.regular,
                                fontSize: FontHelper.size_16)),
                            GestureDetector(
                                onTap: () => Navigator.pop(context),
                                  // Navigator.pushNamed(context, RouteName.logIn);

                                child: const Text(AppString.signIn, style: TextStyle(
                                    color: ColorHelper.primaryColor,
                                    fontWeight: FontHelper.bold,
                                    fontSize: FontHelper.size_16,
                                    // decoration: TextDecoration.underline,
                                    decorationColor: ColorHelper.primaryColor),)),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),



              ],
            ),
          ),
        )
    );
  }

  Widget signUpButton () {
    

    return BlocProvider(
      create: (_) => UserSignupCubit(),
      child: BlocBuilder<UserSignupCubit, UserSignupState>(
        builder: (context, state) {
          return CommonButton(
            onPress: (){

              if(state is UserSignupLoading){

              }else{
                if(_formKey.currentState!.validate()){
                  context.read<UserSignupCubit>().userSignUp(
                      context,
                      fullNameController.text,
                      emailController.text.toString(),
                      passwordController.text.toString(),
                      phoneController.text.toString());
                }
              }
              },
              child: state is UserSignupLoading? loadingButton():
              arrowButtonRow(
                  title: AppString.signUp,
                  leftIconColor: Colors.transparent,
                  rightIconColor: ColorHelper.secondaryColor
              ));

        }
      ),
    );
  }
}



showCustomCupertinoDialog(BuildContext context, String? title) {
  showDialog(
    barrierDismissible: false,
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        elevation: 1.0,
        titlePadding: const EdgeInsets.all(DimensHelper.dimens_12),
        contentPadding: const EdgeInsets.all(DimensHelper.dimens_12),
        alignment: Alignment.topCenter,
        title:Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: Text(
                title ?? "This is your OTP $title",
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
            const SizedBox(width: DimensHelper.dimens_8),
            CircleAvatar(
              radius: DimensHelper.dimens_24,
              backgroundColor: ColorHelper.primaryColor,
              child: IconButton(onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close,color: ColorHelper.secondaryColor)),
            ),
          ],
        ),
      );
    },
  );




}
