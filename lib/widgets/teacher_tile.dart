import 'package:flutter/material.dart';

class TeacherTile extends StatelessWidget {
  const TeacherTile({
    super.key,
    required this.name,
    required this.subject,
    this.classCount,
    this.image,
    this.child,
    this.onTap,
  });

  final String name;
  final String subject;
  final int? classCount;
  final ImageProvider? image;
  final Widget? child;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 0.002,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 30,
                backgroundImage: image,
                backgroundColor: Colors.grey.shade200,
                child: image == null ? child : null,
              ),

              const SizedBox(width: 16),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                      ),
                    ),

                    const SizedBox(height: 4),

                    Text(
                      subject,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade600,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    const SizedBox(height: 14),

                    if (classCount != null) ...[
                      Row(
                        children: [
                          Icon(
                            Icons.class_outlined,
                            size: 18,
                            color: Colors.grey.shade700,
                          ),

                          const SizedBox(width: 6),

                          Text(
                            '$classCount Classes',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey.shade700,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),

              const SizedBox(width: 8),

              Padding(
                padding: const EdgeInsets.only(top: 30),
                child: Icon(
                  Icons.chevron_right_rounded,
                  size: 28,
                  color: Colors.grey.shade500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
