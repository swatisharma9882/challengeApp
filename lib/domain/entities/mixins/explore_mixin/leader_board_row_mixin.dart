import 'package:sworn_app/core/themes/images.dart';

mixin LeaderBoardRowMixin {
  final List<Map<String, dynamic>> leaderboardUsers = [
    {
      'title': '30-day Fitness Challenge',
      'icon': AppImages.trophyIcon,
      'totalPrice': 500,
      'users': [
        {'name': 'Noah Martinez', 'image': AppImages.userImage, 'streak': 7, 'points': 1250, 'price': 100},
        {'name': 'Ethan Carter', 'image': AppImages.userImage, 'streak': 7, 'points': 1200, 'price': 80},
        {'name': 'Ryan Kim', 'image': AppImages.userImage, 'streak': 7, 'points': 1150, 'price': 65},
        {'name': 'David Park', 'image': AppImages.userImage, 'streak': 7, 'points': 987, 'price': 65},
        {'name': 'Sophia Lee', 'image': AppImages.userImage, 'streak': 5, 'points': 876, 'price': 65},
        {'name': 'David Park', 'image': AppImages.userImage, 'streak': 7, 'points': 987, 'price': 65},
        {'name': 'Noah Martinez', 'image': AppImages.userImage, 'streak': 7, 'points': 1250, 'price': 65},
        {'name': 'Ethan Carter', 'image': AppImages.userImage, 'streak': 7, 'points': 1200, 'price': 65},
        {'name': 'Ryan Kim', 'image': AppImages.userImage, 'streak': 7, 'points': 1150, 'price': 65},
        {'name': 'David Park', 'image': AppImages.userImage, 'streak': 7, 'points': 987, 'price': 65},
        {'name': 'Sophia Lee', 'image': AppImages.userImage, 'streak': 5, 'points': 876, 'price': 65},
        {'name': 'David Park', 'image': AppImages.userImage, 'streak': 7, 'points': 987, 'price': 65},
      ],
    },
    {
      'title': '7-day Running Challenge',
      'icon': AppImages.trophyIcon,
      'totalPrice': 200,
      'users': [
        {'name': 'Alice', 'image': AppImages.userImage, 'streak': 3, 'points': 950, 'price': 100},
        {'name': 'Bob', 'image': AppImages.userImage, 'streak': 2, 'points': 900, 'price': 80},
        {'name': 'Charlie', 'image': AppImages.userImage, 'streak': 1, 'points': 850, 'price': 20},
      ],
    },
  ];

}
