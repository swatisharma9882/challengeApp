import 'package:sworn_app/core/api/result.dart';
import 'package:sworn_app/data/model/request_model/daily_check_in_request.dart';
import 'package:sworn_app/data/model/response_model/pending_pot_response.dart';
import 'package:sworn_app/data/model/response_model/success_response_model.dart';

abstract class DailyCheckInRepository {

  Future<ApiResult<SuccessResponseModel>> checkIn(DailyCheckInRequest request);
  Future<ApiResult<PendingPotResponseModel>> getPendingPot();
 }