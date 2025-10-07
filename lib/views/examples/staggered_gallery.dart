import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

class StaggeredGallery extends StatelessWidget {
  const StaggeredGallery({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final List<String> images = <String>['1.jpeg', '2.jpg', '3.jpg', '4.jpg'];
    return Scaffold(
      appBar: AppBar(title: const Text('Staggered Gallery')),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: MasonryGridView.count(
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          itemCount: images.length,
          itemBuilder: (BuildContext context, int index) {
            return ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                images[index],
                fit: BoxFit.cover,
              ),
            );
          },
        ),
      ),
    );
  }
}


