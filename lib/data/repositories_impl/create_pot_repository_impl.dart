
import 'package:sworn_app/core/api/api_client.dart';
import 'package:sworn_app/core/api/api_constants.dart';
import 'package:sworn_app/core/api/result.dart';
import 'package:sworn_app/data/model/request_model/create_pot_request.dart';
import 'package:sworn_app/data/model/response_model/active_pot_response.dart';
import 'package:sworn_app/data/model/response_model/pod_categories_response.dart';
import 'package:sworn_app/data/model/response_model/success_response_model.dart';
import 'package:sworn_app/domain/repositories/create_pot_repository.dart';

class CreatePotRepositoryImpl implements CreatePotRepository {
  final ApiClient client;

  CreatePotRepositoryImpl({required this.client});

  @override
  Future<ApiResult<PodCategoriesResponse>> getPodCategories() async{
    final result = await client.get<PodCategoriesResponse>(
      ApiConstants.getPotCategories,
      fromJson: (json) => PodCategoriesResponse.fromJson(json),
    );

    if (result is ApiSuccess<PodCategoriesResponse>) {
      print('Result $result');
    }

    return result;
  }

  @override
  Future<ApiResult<SuccessResponseModel>> createChallengePod(CreatePotRequest request) async{
    final result = await client.uploadFiles<SuccessResponseModel>(
      ApiConstants.createChallenge,
      files: request.getUploadFiles(),
      additionalData: request.toJson(),
      fromJson: (json) => SuccessResponseModel.fromJson(json),
    );

    if (result is ApiSuccess<SuccessResponseModel>) {
      print('Result $result');
    }

    return result;
  }

  @override
  Future<ApiResult<ActivePotsResponse>> getActivePods() async{
    final result = await client.get<ActivePotsResponse>(
      ApiConstants.getActivePots,
      fromJson: (json) => ActivePotsResponse.fromJson(json),
    );

    if (result is ApiSuccess<ActivePotsResponse>) {
    }

    return result;
  }
}