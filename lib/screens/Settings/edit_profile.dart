import 'package:centavizers/utils/globle_export_file.dart';
import 'package:flutter/material.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {


  @override
  void initState() {
    super.initState();
    fullNameFocusNode.addListener(() {if (mounted) {setState(() {});}});
    refFocusNode.addListener(() {if (mounted) {setState(() {});}});
    refUserFocusNode.addListener(() {if (mounted) {setState(() {});}});
    emailFocusNode.addListener(() {if (mounted) {setState(() {});}});
  }



  final TextEditingController fullNameController = TextEditingController(text: StorageHelper().getUserName());
  final FocusNode fullNameFocusNode = FocusNode();
  final TextEditingController emailController = TextEditingController(text: StorageHelper().getUserEmail());
  final FocusNode emailFocusNode = FocusNode();
  final TextEditingController passwordController = TextEditingController();
  final FocusNode passwordFocusNode = FocusNode();
  final TextEditingController phoneController = TextEditingController(text: StorageHelper().getUserMobileNumber());

  final TextEditingController refController = TextEditingController(text: StorageHelper().getUserRef());
  final FocusNode refFocusNode = FocusNode();

  final TextEditingController refUserController =
  StorageHelper().getRefBy() != "null"
      ? TextEditingController(text: StorageHelper().getRefBy())
      : TextEditingController(text: '');

  final FocusNode refUserFocusNode = FocusNode();

  // MaskedTextController(mask: "000-000-0000");
  final FocusNode phoneFocusNode = FocusNode();



  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    if (mounted) {
      fullNameFocusNode.dispose();
      emailFocusNode.dispose();
      phoneFocusNode.dispose();
      passwordFocusNode.dispose();
      refFocusNode.dispose();
      refUserFocusNode.dispose();

      fullNameController.dispose();
      emailController.dispose();
      passwordController.dispose();
      phoneController.dispose();
      refUserController.dispose();
      refUserController.dispose();
    }
    super.dispose();
  }


  // final FlCountryCodePicker flCountryCodePicker = const FlCountryCodePicker();
  File? imageFileData;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:const Text(
          AppString.editProfile,
          style: TextStyle(color: ColorHelper.primaryColor,
              fontSize: FontHelper.size_22,
              fontWeight: FontHelper.bold),),
          leading: const BackButtonWidget()

      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: DimensHelper.dimens_20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              const SizedBox(height: DimensHelper.dimens_18),

              BlocListener<EditProfileCubit, EditProfileState>(
                listener: (context, state) {
                  if (state is EditProfileSuccess) {
                    imageFileData = state.profilePicture;
                    // toastMessage(AppString.profileUploaded);
                  } else if (state is EditProfileError) {
                    toastMessage(state.message);
                  }
                  StorageHelper().getProfileImage().toString();
                },
                child: Center(
                  child: CircleAvatar(
                    radius: DimensHelper.dimens_60,
                    backgroundColor: ColorHelper.primaryColor,
                    child: Stack(
                      children: [
                        Center(
                          child: CircleAvatar(
                            backgroundColor: ColorHelper.whiteColor,
                            radius: DimensHelper.dimens_55,
                            child: BlocBuilder<EditProfileCubit, EditProfileState>(
                              builder: (context, state) {
                                if (state is EditProfileLoading) {
                                  return const Center(
                                    child: CircularProgressIndicator(
                                      color: ColorHelper.primaryColor,
                                      strokeWidth: 2,
                                    ),
                                  );
                                }
                                else if (state is EditProfileSuccess && state.profilePicture != null) {
                                  return CircleAvatar(
                                    radius: DimensHelper.dimens_55,
                                    backgroundImage: FileImage(state.profilePicture!),
                                  );
                                }
                                else{
                                  customNetworkImage(
                                    bgColor: Colors.transparent,
                                    radius: DimensHelper.dimens_55,
                                    width:  context.globalSize.width,
                                    height:  context.globalSize.height,
                                    fit: BoxFit.fill,
                                    imgUrl: StorageHelper().getProfileImage(),
                                  );
                                }
                                return
                                  customNetworkImage(
                                    bgColor: Colors.transparent,
                                    radius: DimensHelper.dimens_55,
                                    width:  context.globalSize.width,
                                    height:  context.globalSize.height,
                                    fit: BoxFit.fill,
                                    imgUrl: StorageHelper().getProfileImage(),
                                  );
                              },
                            ),
                          ),
                        ),


                        Align(
                          alignment: Alignment.bottomRight,
                          child: GestureDetector(
                            onTap: () {
                              _showImagePickerDialog(context:context,
                                cameraOnTap: (){
                                  context.read<EditProfileCubit>().pickAndCropProfileImage(pickerSource:  ImageSource.camera,context: context);
                                  Navigator.pop(context);
                                },
                                 galleryOnTap: (){
                                   context.read<EditProfileCubit>().pickAndCropProfileImage(pickerSource:  ImageSource.gallery,context: context);
                                   Navigator.pop(context);
                              }
                              );
                            },
                            child: const CircleAvatar(
                              radius: 18,
                              backgroundColor: ColorHelper.primaryColor,
                              child: Icon(
                                Icons.mode_edit_outlined,
                                color: ColorHelper.secondaryColor,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),


              const SizedBox(height: DimensHelper.dimens_30),

              const Text("Full Name",style: TextStyle(
                  fontSize: FontHelper.size_14,
                  color: ColorHelper.greyColor)),
              const SizedBox(height: DimensHelper.dimens_10),

              CommonTextField(
                  controller: fullNameController,
                  currentFocus: fullNameFocusNode,
                  nextFocus: (refController.text.toString().isNotEmpty) ?
                  refUserFocusNode : emailFocusNode,
                  hintText: AppString.enterName,
                  errorMessage: AppString.pleasEnterName,
                  icon: Padding(
                    padding: const EdgeInsets.all(DimensHelper.dimens_10),
                    child: Image.asset(AppImages.userIcon,
                        color: fullNameFocusNode.hasFocus
                            ? ColorHelper.primaryColor
                            : ColorHelper.greyColor,
                        width: DimensHelper.dimens_1, height: DimensHelper.dimens_1, fit: BoxFit.contain
                    ),
                  )
              ),


              // phoneController.text.toString() == 'null' ?
              // const SizedBox() :
              // const SizedBox(height: DimensHelper.dimens_20,),

              // phoneController.text.toString() == 'null' ?
              //   const SizedBox() :
              // PhoneNumberTextField(
              //     readOnly:   true,
              //     controller: phoneController,
              //     focusNode: phoneFocusNode,),

              const SizedBox(height: DimensHelper.dimens_20),

              const Text("Email",style: TextStyle(
                  fontSize: FontHelper.size_14,
                  color: ColorHelper.greyColor)),
              const SizedBox(height: DimensHelper.dimens_10),

              EmailTextField(
                readOnly: true,
                  controller: emailController,
                currentFocus: emailFocusNode,
                nextFocus:  refFocusNode,
              ),

              // const SizedBox(height: DimensHelper.dimens_20),

              // EmailTextField(
              //     readOnly: true,
              //     controller: emailController,
              //     currentFocus: emailFocusNode,
              //     nextFocus: passwordFocusNode
              // ),

              // EmailTextField(
              //     controller: emailController,
              //     currentFocus: emailFocusNode
              // ),
              const SizedBox(height: DimensHelper.dimens_20),

              const Text("Referral Code",style: TextStyle(
                  fontSize: FontHelper.size_14,
                  color: ColorHelper.greyColor)),
              const SizedBox(height: DimensHelper.dimens_10),


              CommonTextField(
                  readOnly: true,
                  controller: refController,
                  currentFocus: refFocusNode,
                  nextFocus: refUserFocusNode,
                  hintText: AppString.enterRef,
                  // errorMessage: AppString.pleasEnterRef,
                  icon: Padding(
                    padding: const EdgeInsets.all(DimensHelper.dimens_10),
                    child: Icon(Icons.card_giftcard,
                      color: refFocusNode.hasFocus
                          ? ColorHelper.primaryColor
                          : ColorHelper.greyColor)
                    // Image.asset(AppImages.userIcon,
                    //     color: fullNameFocusNode.hasFocus
                    //         ? ColorHelper.primaryColor
                    //         : ColorHelper.greyColor,
                    //     width: DimensHelper.dimens_1, height: DimensHelper.dimens_1, fit: BoxFit.contain
                    // ),
                  )
              ),

              const SizedBox(height: DimensHelper.dimens_20),

              const Text("Referred By",style: TextStyle(
                  fontSize: FontHelper.size_14,
                  color: ColorHelper.greyColor)),
              const SizedBox(height: DimensHelper.dimens_10),

              CommonTextField(
                readOnly: (StorageHelper().getRefBy() != "null" && StorageHelper().getRefBy() != "")? true : false,
                  controller: refUserController,
                  currentFocus: refUserFocusNode,
                  nextFocus: fullNameFocusNode,
                  hintText: AppString.enterRef,
                  // errorMessage: AppString.pleasEnterRef,
                  icon: Padding(
                    padding: const EdgeInsets.all(DimensHelper.dimens_10),
                    child: Icon(Icons.card_giftcard,
                      color: refUserFocusNode.hasFocus
                          ? ColorHelper.primaryColor
                          : ColorHelper.greyColor)
                    // Image.asset(AppImages.userIcon,
                    //     color: fullNameFocusNode.hasFocus
                    //         ? ColorHelper.primaryColor
                    //         : ColorHelper.greyColor,
                    //     width: DimensHelper.dimens_1, height: DimensHelper.dimens_1, fit: BoxFit.contain
                    // ),
                  )
              ),

              const SizedBox(height: DimensHelper.dimens_20),
            ],
          ),
        ),
      ),
      bottomNavigationBar: updateButton(),
    );
  }

  Widget updateButton() {
    

    return BlocProvider(
      create: (_) => EditUserProfileCubit(),
      child: BlocBuilder<EditUserProfileCubit, EditUserProfileState>(

          builder: (context, state) {
    return Padding(
      padding: const EdgeInsets.only(
          left: DimensHelper.dimens_40,
          right: DimensHelper.dimens_40,
          bottom: DimensHelper.dimens_60
      ),
      child: CommonButton(
          onPress: () {
            // if(state is UserSignupLoading){
            //
            // }else{
              if(_formKey.currentState!.validate()){
                context.read<EditUserProfileCubit>().editProfile(
                    context,
                    imageFileData,
                    fullNameController.text.toString(),
                    refUserController.text.toString()?? 'null'
                );
              }
            // }
          },
          child:
          state is EditUserProfileLoading? loadingButton():
          arrowButtonRow(
              title: AppString.update,
              leftIconColor: Colors.transparent,
              rightIconColor: ColorHelper.secondaryColor
          )),
    );

          }
      ),
    );
  }



  void _showImagePickerDialog({context, cameraOnTap,galleryOnTap}) {
    showCupertinoModalPopup(
      context: context,
      builder: (BuildContext context) {
        return CupertinoActionSheet(
          title: const Text("Choose Profile Image",
              style: TextStyle(color: ColorHelper.blackColor,
                  fontWeight: FontHelper.medium2, fontSize: FontHelper.size_16)),
          actions: [
            CupertinoActionSheetAction(
              onPressed: cameraOnTap??(){},
              child: const Text("Camera",
                  style: TextStyle(color: ColorHelper.primaryColor,
                      fontWeight: FontHelper.medium, fontSize: FontHelper.size_14)),
            ),
            CupertinoActionSheetAction(
              onPressed: galleryOnTap ?? (){},
              child: const Text("Gallery",
                  style: TextStyle(color: ColorHelper.primaryColor,
                      fontWeight: FontHelper.medium, fontSize: FontHelper.size_14)),
            ),
          ],
          cancelButton: CupertinoActionSheetAction(
            onPressed: () {
              Navigator.pop(context);
            },
            isDestructiveAction: true,
            child: const Text("Cancel",
                style: TextStyle(color: ColorHelper.redColor,
                    fontWeight: FontHelper.medium, fontSize: FontHelper.size_14)),
          ),
        );
      },
    );
  }
}





