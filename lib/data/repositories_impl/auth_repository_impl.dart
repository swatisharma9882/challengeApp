import 'package:sworn_app/core/api/api_client.dart';
import 'package:sworn_app/core/api/api_constants.dart';
import 'package:sworn_app/core/api/result.dart';
import 'package:sworn_app/core/utils/app_logger.dart';
import 'package:sworn_app/data/datasources/shared_preferences.dart';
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
import 'package:sworn_app/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final ApiClient client;

  AuthRepositoryImpl({required this.client});
  @override
  Future<ApiResult<SignupResponse>> signup(SignupRequest request) async {
    final result = await client.post<SignupResponse>(
      ApiConstants.signup,
      data: request.toJson(),
      fromJson: (json) => SignupResponse.fromJson(json),
    );

    if (result is ApiSuccess<SignupResponse>) {
      await AppStorage().saveToken(result.data.data?.accessToken ?? '');
    await  AppStorage().saveUserEmail(result.data.data?.email ?? '');
      await AppStorage().saveIsQuestionCompleted(result.data.data?.isQuestionsCompleted ?? false);
      await AppStorage().saveIsUserLoggedIn(result.data.data?.isEmailVerified ?? false);

    }

    return result;
  }

  @override
  Future<ApiResult<VerifyOtpResponse>> verifyOtp(VerifyOtpRequest request) async{
    final result = await client.post<VerifyOtpResponse>(
      ApiConstants.verifyOtp,
      data: request.toJson(),
      fromJson: (json) => VerifyOtpResponse.fromJson(json),
    );

    if (result is ApiSuccess<VerifyOtpResponse>) {
      AppLogger.instance.e('Result $result');
      await AppStorage().saveToken(result.data.data?.token ?? '');
      await AppStorage().saveIsQuestionCompleted(false);
    }

    return result;
  }

  @override
  Future<ApiResult<ResendOtpResponse>> resendOtp(ResendOtpRequest request) async{
    final result = await client.post<ResendOtpResponse>(
      ApiConstants.resendOtp,
      data: request.toJson(),
      fromJson: (json) => ResendOtpResponse.fromJson(json),
    );

    if (result is ApiSuccess<ResendOtpResponse>) {
      AppLogger.instance.e('Result ${result.data}');
    }

    return result;
  }

  @override
  Future<ApiResult<AddAnswerResponse>> addAnswer(AddAnswerRequest request) async{
    final result = await client.post<AddAnswerResponse>(
      ApiConstants.addQuestions,
      data: request.toJson(),
      fromJson: (json) => AddAnswerResponse.fromJson(json),
    );

    if (result is ApiSuccess<AddAnswerResponse>) {
      await AppStorage().saveIsQuestionCompleted(result.data.data?.isQuestionsCompleted ?? false);
      await AppStorage().saveIsUserLoggedIn(result.data.data?.isEmailVerified ?? false);
      AppLogger.instance.e('Result ${result.data}');
    }

    return result;
  }

  @override
  Future<ApiResult<VerifyOtpResponse>> forgetVerifyOtp(VerifyOtpRequest request) async{
    final result = await client.post<VerifyOtpResponse>(
      ApiConstants.verifyForgetPassword,
      data: request.toJson(),
      fromJson: (json) => VerifyOtpResponse.fromJson(json),
    );

    if (result is ApiSuccess<VerifyOtpResponse>) {
      AppLogger.instance.e('Result $result');
      await AppStorage().saveToken(result.data.data?.token ?? '');
    }

    return result;
  }

  @override
  Future<ApiResult<SuccessResponseModel>> resetNewPassword(ResetPasswordRequest request) async{
    final result = await client.post<SuccessResponseModel>(
      ApiConstants.setResetPassword,
      data: request.toJson(),
      fromJson: (json) => SuccessResponseModel.fromJson(json),
    );

    if (result is ApiSuccess<SuccessResponseModel>) {

    }

    return result;
  }

  @override
  Future<ApiResult<SignInResponse>> signIn(SignInRequest request) async{
    final result = await client.post<SignInResponse>(
      ApiConstants.signIn,
      data: request.toJson(),
      fromJson: (json) => SignInResponse.fromJson(json),
    );

    if (result is ApiSuccess<SignInResponse>) {
      AppStorage().saveUserEmail(result.data.data?.email ?? '');
      AppStorage().saveIsQuestionCompleted(result.data.data?.isQuestionsCompleted ?? false);
      AppStorage().saveIsUserLoggedIn(result.data.data?.isEmailVerified ?? false);
      AppStorage().saveToken(result.data.data?.accessToken ?? '');
      AppStorage().saveUserName(result.data.data?.name ?? '');
      AppStorage().saveUserId(result.data.data?.id ?? '');
    }

    return result;
  }

  @override
  Future<ApiResult<SuccessResponseModel>> logout() async{
    final result = await client.post<SuccessResponseModel>(
      ApiConstants.logout,
      fromJson: (json) => SuccessResponseModel.fromJson(json),
    );

    if (result is ApiSuccess<SuccessResponseModel>) {
      AppStorage().clearAll();
    }

    return result;
  }


}
