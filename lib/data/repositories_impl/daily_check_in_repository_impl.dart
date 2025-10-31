import 'package:sworn_app/core/api/api_client.dart';
import 'package:sworn_app/core/api/api_constants.dart';
import 'package:sworn_app/core/api/result.dart';
import 'package:sworn_app/core/utils/app_logger.dart';
import 'package:sworn_app/data/model/request_model/daily_check_in_request.dart';
import 'package:sworn_app/data/model/response_model/pending_pot_response.dart';
import 'package:sworn_app/data/model/response_model/success_response_model.dart';
import 'package:sworn_app/domain/repositories/daily_check_in_repository.dart';

class DailyCheckInRepositoryImpl implements DailyCheckInRepository {
  final ApiClient client;

  DailyCheckInRepositoryImpl({required this.client});

  @override
  Future<ApiResult<SuccessResponseModel>> checkIn(DailyCheckInRequest request) async{
    final result = await client.uploadFiles<SuccessResponseModel>(
      ApiConstants.dailyCheckIn,
      files: request.getUploadFiles(),
      additionalData: request.toJson(),
      fromJson: (json) => SuccessResponseModel.fromJson(json),
    );

    if (result is ApiSuccess<SuccessResponseModel>) {
      AppLogger.instance.e('Result $result');
    }

    return result;
  }


  @override
  Future<ApiResult<PendingPotResponseModel>> getPendingPot() async {
    final result = await client.get<PendingPotResponseModel>(
      ApiConstants.pendingPot,
      fromJson: (json) => PendingPotResponseModel.fromJson(json),
    );

    if (result is ApiSuccess<PendingPotResponseModel>) {}

    return result;
  }




 }