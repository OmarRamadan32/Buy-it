import 'package:flutter/material.dart';

class ProductItemimage extends StatelessWidget {
  const new({super.key,required this.image});
 final String image;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: 3,
      child: Image.network(
        image,
        fit: BoxFit.fitHeight,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) {
            return child;
          }
          return const Center(child: CircularProgressIndicator(strokeWidth: 2));
        },
        errorBuilder: (context, error, stackTrace) {
          return const ColoredBox(
            color: Color(0xFFE0E0E0),
            child: Center(child: Icon(Icons.broken_image_outlined)),
          );
        },
      ),
    );
  }
}
