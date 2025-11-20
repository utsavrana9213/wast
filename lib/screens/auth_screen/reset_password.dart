

import 'package:flutter/material.dart';

import '../../utils/globle_export_file.dart';

class ResetPassword extends StatefulWidget {
  final Map args;
  const ResetPassword({super.key, required this.args});

  @override
  State<ResetPassword> createState() => _ResetPasswordState();
}

class _ResetPasswordState extends State<ResetPassword> {

  final TextEditingController passwordController = TextEditingController();
  final FocusNode passwordFocusNode = FocusNode();
  final TextEditingController confirmPasswordController = TextEditingController();
  final FocusNode confirmPasswordFocusNode = FocusNode();

  String userEmail = "";
  final _formKey = GlobalKey<FormState>();

  bool isBottomSheet = false;


  @override
  void initState() {
    // printValue(widget.args);
    if(widget.args.containsKey('userEmail')){
      userEmail = widget.args['userEmail'];
    }
    // passwordFocusNode.addListener(_onFocusChange);
    // confirmPasswordFocusNode.addListener(_onFocusChange);
    super.initState();
  }



  @override
  void dispose() {
    // passwordFocusNode.removeListener(_onFocusChange);
    // confirmPasswordFocusNode.removeListener(_onFocusChange);
    passwordFocusNode.dispose();
    confirmPasswordFocusNode.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }


  // void _onFocusChange() {
  //   if (mounted) {
  //     setState(() {});
  //   }
  // }


  @override
  Widget build(BuildContext context) {
    

    return Scaffold(
      appBar: AppBar(
          leading: const BackButtonWidget()
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: DimensHelper.dimens_20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(AppString.resentPassword, style: TextStyle(color: ColorHelper.primaryColor, fontSize: FontHelper.size_22, fontWeight: FontHelper.bold),),

              const SizedBox(height: DimensHelper.dimens_10,),
               const Text(AppString.resentPasswordDes, style: TextStyle(color: ColorHelper.greyColor, fontSize:
               FontHelper.size_16, fontWeight: FontHelper.regular),),

              const SizedBox(height: DimensHelper.dimens_30,),

               PasswordTextField(controller: passwordController,
                 currentFocus: passwordFocusNode,
                 hintText: AppString.enterNewPassword,
                 nextFocus: confirmPasswordFocusNode,),

              const SizedBox(height: DimensHelper.dimens_20,),

              PasswordTextField(controller: confirmPasswordController,
                currentFocus: confirmPasswordFocusNode,
                hintText: AppString.enterConfirmPassword
                // nextFocus: null,
              ),

              SizedBox(height: context.globalSize.height/2.5),

              Padding(
                padding:  EdgeInsets.symmetric(
                    horizontal: context.globalSize.width/DimensHelper.dimens_20),
                child: Column(
                  children: [

                    createNewPasswordButton(),

                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }


  Widget createNewPasswordButton () {
    

    return BlocProvider(
      create: (_) => ResetPasswordCubit(),
      child: BlocBuilder<ResetPasswordCubit, ResetPasswordState>(
          builder: (context, state) {
            return CommonButton(
                onPress: () {
                  setState(() => isBottomSheet = true);
                  if (state is ResetPasswordLoading) {} else {
                    if (_formKey.currentState!.validate()) {
                      if (passwordController.text.toString() != confirmPasswordController.text.toString()) {
                        toastMessage(AppString.passwordsMismatch);
                      } else {
                        context.read<ResetPasswordCubit>().resetPassword(
                            context, userEmail, passwordController.text.toString());
                      }
                    }
                  }
                },
                child: state is ResetPasswordLoading ? loadingButton() : arrowButtonRow(
                    title: AppString.save,
                    leftIconColor: Colors.transparent,
                    rightIconColor: ColorHelper.secondaryColor
                ));
          }
      ),
    );
  }
}


void showBottomSheetWidget(BuildContext context,onPress,buttonTitle) {
  showModalBottomSheet(
    context: context,
    elevation: 0,
    backgroundColor: ColorHelper.primaryColor,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(DimensHelper.dimens_40)),
    ),
    builder: (BuildContext context) {
      return _buildBottomSheetWidget(context,onPress,buttonTitle); // Your bottom sheet widget
    },
  );
}

Widget _buildBottomSheetWidget(BuildContext context,onPress,buttonTitle) {
  return SingleChildScrollView(
    padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom,
    ),
    child: Container(
      width: double.maxFinite,
      decoration: const BoxDecoration(
          color: ColorHelper.primaryColor,
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(DimensHelper.dimens_40),
            topLeft: Radius.circular(DimensHelper.dimens_40),
          )
      ),
      padding: EdgeInsets.symmetric(horizontal: context.globalSize.width/DimensHelper.dimens_10),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Image.asset(AppImages.lockedIcon,
            width: context.globalSize.width/DimensHelper.dimens_4,
            height: context.globalSize.height/DimensHelper.dimens_4,
          ),
          const Text(
            AppString.congrass,
            style:  TextStyle(
              color: ColorHelper.whiteColor,
              fontWeight: FontHelper.bold,
              fontSize: FontHelper.size_20,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: DimensHelper.dimens_20),

          const Text(AppString.continuesDes,
            style:  TextStyle(
              color: ColorHelper.whiteColor,
              fontWeight: FontHelper.regular,
              fontSize: FontHelper.size_14,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: DimensHelper.dimens_40),

          CommonButton(
            bgColor: ColorHelper.whiteColor,
            onPress: onPress,
                // Navigator.pushNamed(context, RouteName.logIn),
            child:
            // state is UserLogInLoading ? loadingButton() :
            arrowButtonRow(
              title: buttonTitle ?? AppString.backToSignIn,
              titleColor: ColorHelper.primaryColor,
              leftIconColor: Colors.transparent,
              rightIconColor: ColorHelper.secondaryColor,
            ),
          ),
          const SizedBox(height: DimensHelper.dimens_40),

        ],
      ),
    ),
  );
}



