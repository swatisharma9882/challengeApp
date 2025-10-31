import 'package:sworn_app/core/api/api_client.dart';
import 'package:sworn_app/core/api/api_constants.dart';
import 'package:sworn_app/core/api/result.dart';
import 'package:sworn_app/core/utils/app_logger.dart';
import 'package:sworn_app/data/model/request_model/pot_detail_request.dart';
import 'package:sworn_app/data/model/response_model/success_response_model.dart';
import 'package:sworn_app/domain/repositories/join_pot_repository.dart';

class JoinPotRepositoryImpl implements JoinPotRepository {
  final ApiClient client;

  JoinPotRepositoryImpl({required this.client});

  @override
  Future<ApiResult<SuccessResponseModel>> joinPotFree(PotDetailRequestModel request) async{
    final result = await client.post<SuccessResponseModel>(
      ApiConstants.joinFreePot,
      data: request.toJson(),
      fromJson: (json) => SuccessResponseModel.fromJson(json),
    );

    if (result is ApiSuccess<SuccessResponseModel>) {
      AppLogger.instance.e('Result ${result.data}');
    }

    return result;
  }




}