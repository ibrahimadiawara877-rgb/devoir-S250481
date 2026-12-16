import 'package:flutter/material.dart';

class BrandLogo extends StatelessWidget {
  const BrandLogo({super.key, this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    final size = compact ? 34.0 : 72.0;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(compact ? 11 : 22),
          child: Image.asset(
            'assets/image/ibra_store_logo.png',
            width: size,
            height: size,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => Container(
              width: size,
              height: size,
              color: const Color(0xFF152D35),
              child: Icon(
                Icons.phone_iphone_rounded,
                color: const Color(0xFFB7D9C9),
                size: compact ? 20 : 39,
              ),
            ),
          ),
        ),
        SizedBox(width: compact ? 9 : 13),
        Flexible(
          child: Text(
            'IBRA STORE',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: const Color(0xFF152D35),
              fontSize: compact ? 16 : 23,
              fontWeight: FontWeight.w800,
              letterSpacing: compact ? 1.2 : 2.1,
            ),
          ),
        ),
      ],
    );
  }
}
