import 'package:sworn_app/core/api/api_client.dart';
import 'package:sworn_app/core/api/api_constants.dart';
import 'package:sworn_app/core/api/result.dart';
import 'package:sworn_app/core/utils/app_logger.dart';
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
import 'package:sworn_app/domain/repositories/create_pot_repository.dart';

class CreatePotRepositoryImpl implements CreatePotRepository {
  final ApiClient client;

  CreatePotRepositoryImpl({required this.client});

  @override
  Future<ApiResult<PodCategoriesResponse>> getPodCategories() async {
    final result = await client.get<PodCategoriesResponse>(
      ApiConstants.getPotCategories,
      fromJson: (json) => PodCategoriesResponse.fromJson(json),
    );

    if (result is ApiSuccess<PodCategoriesResponse>) {
      AppLogger.instance.e('Result $result');
    }

    return result;
  }

  @override
  Future<ApiResult<SuccessResponseModel>> createChallengePot(CreatePotRequest request) async {
    final result = await client.uploadFiles<SuccessResponseModel>(
      ApiConstants.createChallenge,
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
  Future<ApiResult<ActivePotsResponse>> getActivePots() async {
    final result = await client.get<ActivePotsResponse>(
      ApiConstants.getActivePots,
      fromJson: (json) => ActivePotsResponse.fromJson(json),
    );

    if (result is ApiSuccess<ActivePotsResponse>) {}

    return result;
  }

  @override
  Future<ApiResult<AvailablePotResponse>> getAvailablePots() async {
    final result = await client.get<AvailablePotResponse>(
      ApiConstants.getAvailablePots,
      fromJson: (json) => AvailablePotResponse.fromJson(json),
    );

    if (result is ApiSuccess<AvailablePotResponse>) {}

    return result;
  }

  @override
  Future<ApiResult<CompletedPotsResponse>> getCompletedPots() async {
    final result = await client.get<CompletedPotsResponse>(
      ApiConstants.getCompletedPots,
      fromJson: (json) => CompletedPotsResponse.fromJson(json),
    );

    if (result is ApiSuccess<CompletedPotsResponse>) {}

    return result;
  }

  @override
  Future<ApiResult<ChallengeListResponse>> getChallenge() async {
    final result = await client.get<ChallengeListResponse>(
      ApiConstants.getChallenge,
      fromJson: (json) => ChallengeListResponse.fromJson(json),
    );

    if (result is ApiSuccess<ChallengeListResponse>) {}


    AppLogger.instance.e(result);
    return result;
  }

  @override
  Future<ApiResult<CommunityPostResponseModel>> getCommunityPosts() async {
    final result = await client.get<CommunityPostResponseModel>(
      ApiConstants.getCommunity,
      fromJson: (json) => CommunityPostResponseModel.fromJson(json),
    );

    if (result is ApiSuccess<CommunityPostResponseModel>) {}

    AppLogger.instance.e(result);

    return result;
  }

  @override
  Future<ApiResult<GetPotDetailResponseModel>> getPotDetails(PotDetailRequestModel request) async {
    final result = await client.get<GetPotDetailResponseModel>(
      ApiConstants.getPotDetails,
      queryParameters: request.toJson(),
      fromJson: (json) => GetPotDetailResponseModel.fromJson(json),
    );

    if (result is ApiSuccess<GetPotDetailResponseModel>) {

    }
    AppLogger.instance.i(result);
    return result;
  }
}
