import 'package:centavizers/utils/globle_export_file.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> with SingleTickerProviderStateMixin {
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
    // reqPermission();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }


// reqPermission() async {await FirebaseMessaging.instance.requestPermission();}

  final TextEditingController emailController = TextEditingController();
  final FocusNode emailFocusNode = FocusNode();
  final TextEditingController passwordController = TextEditingController();
  final FocusNode passwordFocusNode = FocusNode();

  bool rememberMe = false;
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        // leading: const BackButtonWidget()
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: const EdgeInsets.symmetric(horizontal: DimensHelper.dimens_20),
          child: Column(
            children: [
              SizedBox(height: context.globalSize.height / DimensHelper.dimens_60),
              FadeTransition(
                  opacity: _fadeAnimation,
                  child: buildSplashImage()
              ),

              SizedBox(height: context.globalSize.height / DimensHelper.dimens_60),
              FadeTransition(
                opacity: _fadeAnimation,
                child: const Text(
                  AppString.signIn,
                  style: TextStyle(
                    color: ColorHelper.primaryColor,
                    fontSize: FontHelper.size_28,
                    fontWeight: FontHelper.bold,
                  ),
                ),
              ),
              SizedBox(height: context.globalSize.height / DimensHelper.dimens_30),

              SlideTransition(
                position: _slideAnimation,
                child: customAssetImage(imgName: AppImages.signInPageImage,
                  height: context.globalSize.height / DimensHelper.dimens_3,
                  // decoration: BoxDecoration(borderRadius: BorderRadius.circular(DimensHelper.dimens_10))
                ),
              ),

              Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: context.globalSize.width / DimensHelper.dimens_20,
                    vertical: context.globalSize.height / DimensHelper.dimens_40
                ),
                child: SlideTransition(
                  position: _slideAnimation,
                  child: Column(
                    children: [


                      SizedBox(height: context.globalSize.height / DimensHelper.dimens_40),

                      const GoogleLogInButton(),

                      SizedBox(height: context.globalSize.height / DimensHelper.dimens_40),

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
                      SizedBox(height: context.globalSize.height / DimensHelper.dimens_40),
                      Visibility(
                          visible: Platform.isIOS,
                          child: const AppleLogInButton()),

                      Visibility(
                          visible: Platform.isIOS,
                          child: SizedBox(height: context.globalSize.height / DimensHelper.dimens_40)),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(AppString.doNotHaveAnAccount, style: TextStyle(
                              color: ColorHelper.black,
                              fontWeight: FontHelper.regular,
                              fontSize: FontHelper.size_16)),
                          GestureDetector(
                              onTap: () {
                                Navigator.pushNamed(context, RouteName.signUp);
                              },
                              child: const Text(AppString.signUp, style: TextStyle(
                                  color: ColorHelper.primaryColor,
                                  fontWeight: FontHelper.bold,
                                  fontSize: FontHelper.size_16,
                                  // decoration: TextDecoration.underline,
                                  decorationColor: ColorHelper.primaryColor),)),
                        ],
                      ),
                      
                      SizedBox(height: context.globalSize.height / DimensHelper.dimens_30),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget logInButton() {
    // final AppString = AppString.of(context)!;
    return BlocProvider(
      create: (_) => UserLogInCubit(),
      child: BlocBuilder<UserLogInCubit, UserLogInState>(
          builder: (context, state) {
            return CommonButton(
              onPress: () {
                if (state is UserLogInLoading) {} else {
                  if (_formKey.currentState!.validate()) {
                    context.read<UserLogInCubit>().userLogIn(
                        context, emailController.text.toString(),
                        passwordController.text.toString(),
                        rememberMe
                    );
                  }
                }
              },
              child:
              state is UserLogInLoading ? loadingButton() :
              arrowButtonRow(
                title: AppString.signIn,
                leftIconColor: Colors.transparent,
                rightIconColor: ColorHelper.secondaryColor,
              ),
            );
          }
      ),
    );
  }
}


Widget arrowButtonRow({
  required String title,
  Color leftIconColor = Colors.transparent,
  Color titleColor = Colors.white,
  Color rightIconColor = ColorHelper.primaryColor,
  Color rightArrowIconColor = ColorHelper.primaryColor,
  fontSize
}) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Padding(
        padding: const EdgeInsets.all(8.0),
        child: CircleAvatar(
          backgroundColor: Colors.transparent,
          child: Icon(Icons.arrow_forward, color: leftIconColor ?? ColorHelper.primaryColor),
        ),
      ),
      Text(
        title.toUpperCase(),
        style: TextStyle(
          color: titleColor ?? ColorHelper.whiteColor,
          fontSize: fontSize ?? FontHelper.size_18,
          fontWeight: FontHelper.bold,
        ),
      ),
      Padding(
        padding: const EdgeInsets.all(8.0),
        child: CircleAvatar(
          backgroundColor: rightIconColor,
          child: Icon(Icons.arrow_forward, color: rightArrowIconColor ?? ColorHelper.primaryColor),
        ),
      ),
    ],
  );
}
