import 'package:sworn_app/core/api/result.dart';
import 'package:sworn_app/data/model/request_model/pot_detail_request.dart';
import 'package:sworn_app/data/model/response_model/success_response_model.dart';

abstract class JoinPotRepository {

  Future<ApiResult<SuccessResponseModel>> joinPotFree(PotDetailRequestModel request);
}