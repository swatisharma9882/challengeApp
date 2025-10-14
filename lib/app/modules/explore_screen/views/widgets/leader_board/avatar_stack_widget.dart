import 'package:flutter/material.dart';

class AvatarStack extends StatelessWidget {
  final List<String> imageUrls;
  final double avatarSize;
  final double overlap;
  final double height;

  const AvatarStack({
    super.key,
    required this.imageUrls,
    this.avatarSize = 40,
    this.overlap = 20,
    this.height = 36,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: Stack(
        children: _buildAvatarStack(),
      ),
    );
  }

  List<Widget> _buildAvatarStack() {
    return List.generate(
      imageUrls.length,
          (index) => _buildAvatar(index, imageUrls[index]),
    );
  }

  Widget _buildAvatar(int index, String imageUrl) {
    return Positioned(
      left: index * overlap,
      child: Container(
        width: avatarSize,
        height: avatarSize,
        decoration: const BoxDecoration(shape: BoxShape.circle),
        child: ClipOval(
          child: Image.asset(imageUrl, fit: BoxFit.cover),
        ),
      ),
    );
  }
}
