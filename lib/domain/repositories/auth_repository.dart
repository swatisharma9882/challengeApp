import 'package:sworn_app/core/api/result.dart';
import 'package:sworn_app/data/model/request_model/add_answer_request.dart';
import 'package:sworn_app/data/model/request_model/resend_otp_request.dart';
import 'package:sworn_app/data/model/request_model/reset_password_request.dart';
import 'package:sworn_app/data/model/request_model/sign_in_request.dart';
import 'package:sworn_app/data/model/request_model/sign_up_request.dart';
import 'package:sworn_app/data/model/request_model/verify_otp_request.dart';
import 'package:sworn_app/data/model/response_model/add_answer_response.dart';
import 'package:sworn_app/data/model/response_model/resend_otp_response.dart';
import 'package:sworn_app/data/model/response_model/sign_in_response.dart';
import 'package:sworn_app/data/model/response_model/sign_up_response.dart';
import 'package:sworn_app/data/model/response_model/success_response_model.dart';
import 'package:sworn_app/data/model/response_model/verify_otp_response.dart';

abstract class AuthRepository {

  Future<ApiResult<SignupResponse>> signup(SignupRequest request);

  Future<ApiResult<SignInResponse>> signIn(SignInRequest request);

  Future<ApiResult<VerifyOtpResponse>> verifyOtp(VerifyOtpRequest request);

  Future<ApiResult<ResendOtpResponse>> resendOtp(ResendOtpRequest request);

  Future<ApiResult<AddAnswerResponse>> addAnswer(AddAnswerRequest request);

  Future<ApiResult<VerifyOtpResponse>> forgetVerifyOtp(VerifyOtpRequest request);

  Future<ApiResult<SuccessResponseModel>> resetNewPassword(ResetPasswordRequest request);

  Future<ApiResult<SuccessResponseModel>> logout();

}