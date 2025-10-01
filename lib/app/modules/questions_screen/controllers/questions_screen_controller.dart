import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:sworn_app/app/routes/app_pages.dart';
import 'package:sworn_app/core/api/result.dart';
import 'package:sworn_app/data/model/request_model/add_answer_request.dart';
import 'package:sworn_app/data/model/response_model/add_answer_response.dart';
import 'package:sworn_app/domain/repositories/auth_repository.dart';
import 'package:sworn_app/presentation/widgets/common_snackbar.dart';

class QuestionsScreenController extends GetxController {
  var currentQuestionIndex = 0.obs;
  var selectedAnswers = <String?>[null, null, null].obs;
  var errorMessage = ''.obs;
  final authRepo = Get.find<AuthRepository>();
  final Rxn<AddAnswerResponse> addAnswerResponse = Rxn();
  final RxBool isLoading = false.obs;

  var isOpen = false.obs;

  final List<Map<String, dynamic>> questions = [
    {
      "title": "What type of goal are you aiming to",
      "highlight": "accomplish",
      "category": "Choose a category",
      "options": [
        "Fitness/Health",
        "Learning/Education",
        "Entrepreneurship/Business",
        "Mental Health",
        "Other (create your own)",
      ],
    },
    {
      "title": "When do you usually want to work on this",
      "highlight": "goal",
      "category": "Choose One",
      "options": ["Morning", "Evening", "Night", "Not Sure Yet"],
    },
    {
      "title": "How many days a week do you want to",
      "highlight": "commit",
      "category": "Choose days",
      "options": ["1", "2", "3", "4", "5", "6", "7"],
    },
  ];

  Map<String, dynamic> get currentQuestion => questions[currentQuestionIndex.value];
  String? get currentSelectedAnswer => selectedAnswers[currentQuestionIndex.value];
  bool get canProceed => currentSelectedAnswer != null;
  bool get isLastQuestion => currentQuestionIndex.value == questions.length - 1;

  void toggleDropdown() => isOpen.value = !isOpen.value;
  void openDropdown() => isOpen.value = true;
  void closeDropdown() => isOpen.value = false;

  void selectAnswer(String answer) {
    selectedAnswers[currentQuestionIndex.value] = answer;
    errorMessage.value = '';
    closeDropdown();
  }

  void nextQuestion() {
    if (!canProceed) {
      errorMessage.value = 'Please choose an option';
      return;
    }

    if (isLastQuestion) {
      debugPrint('All questions answered: $selectedAnswers');

      submitAnswer(selectedAnswers);

    } else {
      currentQuestionIndex.value++;
      errorMessage.value = '';
      closeDropdown();
    }
  }

  Future<void> submitAnswer(selectedAnswers) async {
    if (isLoading.value) return;

    try {
      isLoading.value = true;
      AddAnswerRequest request = AddAnswerRequest(
        accomplish: selectedAnswers.isNotEmpty ? selectedAnswers[0] : "",
        goal: selectedAnswers.length > 1 ? selectedAnswers[1] : "",
        commit: selectedAnswers.length > 2 ? selectedAnswers[2] : "",
      );

      var result = await authRepo.addAnswer(request);
      if (result is ApiSuccess<AddAnswerResponse>) {
        addAnswerResponse.value = result.data;
        SnackBarUtil.showSuccess(result.data.message);
        Get.offNamed(Routes.BOTTOM_NAV_BAR_SCREEN);
      } else if (result is ApiFailure<AddAnswerResponse>) {
        SnackBarUtil.showError(result.error.message);
      }
    } catch (e) {
      await Future.delayed(Duration.zero);
      SnackBarUtil.showError(' Error: $e');
    } finally {
      isLoading.value = false;
    }
  }
}
