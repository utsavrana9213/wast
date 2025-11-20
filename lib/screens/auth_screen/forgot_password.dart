import 'package:centavizers/utils/globle_export_file.dart';
import 'package:flutter/material.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {

  final TextEditingController emailController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  final FocusNode emailFocusNode = FocusNode();

  @override
  Widget build(BuildContext context) {
    

    return Scaffold(
      appBar: AppBar(
          leading: const BackButtonWidget()
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: DimensHelper.dimens_20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(AppString.forgotPassword, style: TextStyle(color: ColorHelper.primaryColor, fontSize: FontHelper.size_22, fontWeight: FontHelper.bold),),

              const SizedBox(height: DimensHelper.dimens_10,),
              const Text(AppString.forgotPasswordDes, style: TextStyle(color: ColorHelper.greyColor,
                  fontSize: FontHelper.size_16, fontWeight: FontHelper.regular),),

              const SizedBox(height: DimensHelper.dimens_20,),

              EmailTextField(controller: emailController,
                currentFocus: emailFocusNode),
              // EmailTextField(controller: emailController),


              SizedBox(height: context.globalSize.height/DimensHelper.dimens_2),

              Padding(
                  padding:  EdgeInsets.symmetric(
                      horizontal: context.globalSize.width/DimensHelper.dimens_20),
                  child: resetButton()),
            ],
          ),
        ),
      ),
    );
  }

  Widget resetButton () {
    

    return BlocProvider(
      create: (_) => ForgotPasswordCubit(),
      child: BlocBuilder<ForgotPasswordCubit, ForgotPasswordState>(
          builder: (context, state) {
          return CommonButton(
            onPress: (){
              // Navigator.pushNamed(context, RouteName.verificationCodeForForgotPassword,
              //     arguments: {
              //       'userSignupData': "",
              //     });
              if(state is ForgotPasswordLoading){
              }else{
                if(_formKey.currentState!.validate()){
                  context.read<ForgotPasswordCubit>().forgotPassword(
                      context, emailController.text.toString());
                }
              }
              },
              child: state is  ForgotPasswordLoading? loadingButton():
              arrowButtonRow(
                  title: AppString.send,
                  leftIconColor: Colors.transparent,
                  rightIconColor: ColorHelper.secondaryColor
              ));
        }
      ),
    );
  }
}
