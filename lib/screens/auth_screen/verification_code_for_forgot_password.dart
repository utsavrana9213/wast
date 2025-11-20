import 'package:centavizers/utils/globle_export_file.dart';
import 'package:flutter/material.dart';

class VerificationCodeForForgotPassword extends StatefulWidget {
  final Map args;
  const VerificationCodeForForgotPassword({super.key, required this.args});

  @override
  State<VerificationCodeForForgotPassword> createState() => _VerificationCodeForForgotPasswordState();
}

class _VerificationCodeForForgotPasswordState extends State<VerificationCodeForForgotPassword> {

  final TextEditingController verificationCodeController = TextEditingController();

  final StreamController<int> _controller = StreamController<int>.broadcast();
  Timer? _timer;
  int _secondsLeft = 60;

  Map userSignupData = {};


  @override
  void initState() {
    if(widget.args.containsKey('email')){
      userSignupData = widget.args;
    }
    startTimer ();
    super.initState();
  }


  @override
  void dispose() {
    _timer?.cancel();
    _controller.close();
    verificationCodeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      appBar: AppBar(
          leading: const BackButtonWidget()
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: DimensHelper.dimens_20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(AppString.verificationCode, style: TextStyle(color: ColorHelper.primaryColor, fontSize: FontHelper.size_22, fontWeight: FontHelper
                .bold),),

            const SizedBox(height: DimensHelper.dimens_10,),
            Text("${AppString.verificationCodeDes}\ncode on ${userSignupData['email']??""}", style: const TextStyle(color: ColorHelper
                .greyColor,
                fontSize:
            FontHelper
                .size_16, fontWeight:
            FontHelper.regular),),


            const SizedBox(height: DimensHelper.dimens_30,),

            PinCodeTextField(
              appContext: context,
              length: 4,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              separatorBuilder: (context, i)=> SizedBox(width: 4.w,),
              hintCharacter: '-',
              // obscureText: false,
              // obscuringCharacter: '*',
              pinTheme: PinTheme(
                shape: PinCodeFieldShape.box,
                borderRadius: BorderRadius.circular(12),
                fieldHeight: DimensHelper.dimens_60,
                fieldWidth: DimensHelper.dimens_60,
                inactiveFillColor: ColorHelper.whiteColor,
                inactiveColor: ColorHelper.grey300,
                selectedColor: ColorHelper.primaryColor,
                activeFillColor: ColorHelper.whiteColor,
                activeColor: ColorHelper.grey300,
                selectedFillColor: ColorHelper.whiteColor,
              ),
              animationType: AnimationType.fade,
              cursorColor: ColorHelper.primaryColor,
              textStyle: const TextStyle(fontSize: FontHelper.size_22,
                  color: ColorHelper.black,
                  fontWeight: FontHelper.medium),
              enableActiveFill: true,
              controller: verificationCodeController,
              keyboardType: TextInputType.number,
              onCompleted: (String v){
                // context.read<VerifyOtpCubit>().otpVarification(routeName,mobileNumber, v, deviceToken);
              },
              onChanged: (value) {
                if(value.length == 4){
                  //  context.read<VerifyOtpCubit>().otpVarification(routeName,mobileNumber, value, deviceToken);
                }
              },
            ),

            SizedBox(height: context.globalSize.height/2.5),

            Padding(
              padding:  EdgeInsets.symmetric(
                  horizontal: context.globalSize.width/DimensHelper.dimens_20),
              child: Column(
                children: [

                  BlocProvider(
                    create: (_) => ResendOtpCubit(),
                    child: BlocBuilder<ResendOtpCubit, ResendOtpState>(
                        builder: (context, state) {
                         return
                  Align(
                      alignment: Alignment.center,
                      child: StreamBuilder<int>(
                          stream: _controller.stream,
                          builder: (context, snapshot) {
                            if(_secondsLeft != 0){
                              return Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Text(AppString.resendCode,
                                    style: TextStyle(color: ColorHelper.black,
                                        fontWeight: FontHelper.medium, fontSize:
                                        FontHelper.size_16),),
                                  Text(' 0:$_secondsLeft',
                                    style: const TextStyle(color: ColorHelper.primaryColor,
                                        fontSize: FontHelper.size_16,
                                        fontWeight: FontHelper.regular),),
                                ],
                              );
                            }else{
                              return GestureDetector(
                                onTap: (){
                                  _secondsLeft = 60;
                                  startTimer();
                                  if(state is ResendOtpLoading){

                                  }else{
                                    context.read<ResendOtpCubit>().resendOtp(userSignupData['email']??"", context);
                                  }

                                },
                                child: const Text(AppString.resendCode,
                                    style: TextStyle(color: ColorHelper.black,
                                        fontWeight: FontHelper.medium, fontSize:
                                        FontHelper.size_16)),
                              );
                            }

                          }
                      ));
                      }
                    ),
                  ),

                  const SizedBox(height: DimensHelper.dimens_30,),


                  verifyButton(),

                ],
              ),
            )
          ],
        ),
      ),

    );
  }


  Widget verifyButton () {
    return BlocProvider(
      create: (_) => VerifyOtpCubit(),
      child: BlocBuilder<VerifyOtpCubit, VerifyOtpState>(
          builder: (context, state) {
    return CommonButton(
        onPress: (){
          if(verificationCodeController.text.length != 4){
            toastMessage(AppString.enter4DigitOtp);
          }else {
            if(state is VerifyOtpLoading){

            }else{
              context.read<VerifyOtpCubit>().verifyOtp(
                  context,userSignupData,
                  int.parse(verificationCodeController.text.toString()),
                 true
              );
            }
          }
        },
        child: state is VerifyOtpLoading? loadingButton():
         arrowButtonRow(
            title: AppString.continues,
            leftIconColor: Colors.transparent,
            rightIconColor: ColorHelper.secondaryColor
        ));
        }
      ),
    );
  }

  startTimer () {
    _timer = Timer.periodic(const Duration(seconds: 1), (Timer timer){
      if (_secondsLeft > 0) {
        setState(() {
          _secondsLeft--;
        });
        _controller.add(_secondsLeft);
      } else {
        _timer?.cancel();
      }
    });
  }
}
