import 'package:flutter/material.dart';
import 'package:get/get.dart';

mixin CreatePodStepOneMixin {
  final challengeTitleController = TextEditingController();
  final challengeTitleFocusNode = FocusNode();
  final descriptionController = TextEditingController();
  final descriptionFocusNode = FocusNode();

  final isLoading = false.obs;

  final stepOneFormKey = GlobalKey<FormState>();

  // final authRepo = Get.find<AuthRepository>();
  // final Rxn<ResendOtpResponse> resendOtpResponse = Rxn();



}
