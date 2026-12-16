import 'package:flutter/material.dart';

import '../models/telephone.dart';

class TelephoneImage extends StatelessWidget {
  const TelephoneImage({super.key, required this.telephone});

  final Telephone telephone;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: Image.asset(
        telephone.imagePath,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => Container(
          color: const Color(0xFFE9EFEB),
          alignment: Alignment.center,
          child: const Icon(
            Icons.phone_iphone_rounded,
            color: Color(0xFF19766D),
            size: 52,
          ),
        ),
      ),
    );
  }
}
