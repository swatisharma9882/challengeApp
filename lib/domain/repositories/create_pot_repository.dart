
import 'package:sworn_app/core/api/result.dart';
import 'package:sworn_app/data/model/request_model/create_pot_request.dart';
import 'package:sworn_app/data/model/request_model/pot_detail_request.dart';
import 'package:sworn_app/data/model/response_model/active_pot_response.dart';
import 'package:sworn_app/data/model/response_model/available_pot_response.dart';
import 'package:sworn_app/data/model/response_model/challenge_list_response.dart';
import 'package:sworn_app/data/model/response_model/community_post_response.dart';
import 'package:sworn_app/data/model/response_model/complete_pot_response.dart';
import 'package:sworn_app/data/model/response_model/pod_categories_response.dart';
import 'package:sworn_app/data/model/response_model/pod_detail_response.dart';
import 'package:sworn_app/data/model/response_model/success_response_model.dart';

abstract class CreatePotRepository {

  Future<ApiResult<PodCategoriesResponse>> getPodCategories();
  Future<ApiResult<SuccessResponseModel>> createChallengePot(CreatePotRequest request);
  Future<ApiResult<ActivePotsResponse>> getActivePots();
  Future<ApiResult<AvailablePotResponse>> getAvailablePots();
  Future<ApiResult<CompletedPotsResponse>> getCompletedPots();
  Future<ApiResult<ChallengeListResponse>> getChallenge();
  Future<ApiResult<CommunityPostResponseModel>> getCommunityPosts();
  Future<ApiResult<GetPotDetailResponseModel>> getPotDetails(PotDetailRequestModel potDetailRequestModel);
}