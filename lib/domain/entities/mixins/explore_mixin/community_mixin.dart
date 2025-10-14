import 'package:sworn_app/core/themes/images.dart';

mixin CommunityMixin {

  final List<Map<String, dynamic>> communityPosts = [
    {
      'userName': 'Sarah Johnson',
      'profileImage': AppImages.userImage,
      'activity': 'completed',
      'challengeTitle': '5k Morning Run',
      'timeAgo': '2 hours ago',
      'streakDays': '12 days',
      'streakIcon': AppImages.streakIcon,
      'postImage': AppImages.postImage,
      'likes': 23,
      'comments': 8,
    },
    {
      'userName': 'Michael Smith',
      'profileImage': AppImages.userImage,
      'activity': 'joined',
      'challengeTitle': 'Yoga Flex Challenge',
      'timeAgo': '5 hours ago',
      'streakDays': '5 days',
      'streakIcon': AppImages.streakIcon,
      'postImage': AppImages.postImage,
      'likes': 15,
      'comments': 4,
    },
    {
      'userName': 'Emma Davis',
      'profileImage': AppImages.userImage,
      'activity': 'achieved new personal best in',
      'challengeTitle': 'Cycling Sprint',
      'timeAgo': '1 day ago',
      'streakDays': '20 days',
      'streakIcon': AppImages.streakIcon,
      'postImage': AppImages.postImage,
      'likes': 40,
      'comments': 10,
    },
  ];

}
