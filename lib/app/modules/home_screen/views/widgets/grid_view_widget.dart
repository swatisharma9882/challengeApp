import 'package:flutter/material.dart';
import 'package:staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:sworn_app/core/themes/images.dart';

class GridViewWidget extends StatelessWidget {
  const GridViewWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final images = [
     AppImages.bottomImageOne ,
     AppImages.bottomImageTwo ,
     AppImages.bottomImageFour ,
      AppImages.bottomImageThree ,
      AppImages.bottomImageSix ,
     AppImages.bottomImageFive ,
    ];

    return Padding(
      padding: const EdgeInsets.all(12.0),
      child:  StaggeredGridView.count(
        physics: NeverScrollableScrollPhysics(),
        crossAxisCount: 4,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        staggeredTiles: const [
          StaggeredTile.count(2, 3),
          StaggeredTile.count(2, 1.8),
          StaggeredTile.count(1, 1.5),
          StaggeredTile.count(1, 1.5),
          StaggeredTile.count(2, 1.6),
          StaggeredTile.count(2, 1.3),
        ],
        children: List.generate(6, (index) => _buildImage(images[index])),
      ),
    );
  }

  Widget _buildImage(String path) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(15),
      child: Image.asset(path, fit: BoxFit.cover),
    );
  }
}
