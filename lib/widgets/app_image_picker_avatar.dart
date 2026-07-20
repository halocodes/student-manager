import 'package:flutter/material.dart';

class AppImagePickerAvatar extends StatelessWidget {
  const AppImagePickerAvatar({
    super.key,
    this.image,
    this.onTap,
    this.radius = 70,
    this.label = 'Upload Photo',
  });

  final ImageProvider? image;
  final VoidCallback? onTap;
  final double radius;
  final String label;

  @override
  Widget build(BuildContext context) {
    final hasImage = image != null;

    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: radius * 2,
        height: radius * 2,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            CircleAvatar(
              radius: radius,
              backgroundColor: const Color(0xFFF3F0FF),
              backgroundImage: hasImage ? image : null,
              child: hasImage
                  ? null
                  : Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Icon(
                            Icons.photo_camera_outlined,
                            size: 26,
                            color: Color(0xFF444444),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          label,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF7C6CF2),
                          ),
                        ),
                      ],
                    ),
            ),

            if (hasImage)
              Positioned(
                right: -2,
                bottom: -2,
                child: Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.grey.shade200, width: 1.5),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: .08),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.photo_camera_outlined,
                    size: 20,
                    color: Color(0xFF666666),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
