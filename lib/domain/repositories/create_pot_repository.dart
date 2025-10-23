
import 'package:sworn_app/core/api/result.dart';
import 'package:sworn_app/data/model/request_model/create_pot_request.dart';
import 'package:sworn_app/data/model/response_model/active_pot_response.dart';
import 'package:sworn_app/data/model/response_model/pod_categories_response.dart';
import 'package:sworn_app/data/model/response_model/success_response_model.dart';

abstract class CreatePotRepository {

  Future<ApiResult<PodCategoriesResponse>> getPodCategories();
  Future<ApiResult<SuccessResponseModel>> createChallengePod(CreatePotRequest request);
  Future<ApiResult<ActivePotsResponse>> getActivePods();
}