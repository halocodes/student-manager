import 'package:flutter/material.dart';

class TeacherInfoCard extends StatelessWidget {
  const TeacherInfoCard({
    super.key,
    required this.name,
    required this.subject,
    required this.email,
    required this.phone,
    required this.experience,
    this.image,
    this.child,
  });

  final String name;
  final String subject;
  final String email;
  final String phone;
  final int experience;

  final ImageProvider? image;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 40),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .05),
            blurRadius: .9,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Column(
            children: [
              Container(
                height: 190,
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Color.fromARGB(255, 237, 232, 255),
                  borderRadius: BorderRadius.vertical(top: Radius.circular(14)),
                ),
                child: Padding(
                  padding: const EdgeInsets.only(top: 120, left: 24, right: 24),
                  child: Column(
                    children: [
                      Text(
                        name,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                        ),
                      ),

                      Text(
                        subject,
                        style: const TextStyle(
                          color: Color(0xff7C6CF2),
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 26,
                ),
                child: Column(
                  children: [
                    _InfoRow(title: 'Email', value: email),

                    const SizedBox(height: 20),

                    _InfoRow(title: 'Phone', value: phone),

                    const SizedBox(height: 20),

                    _InfoRow(title: 'Experience', value: experience.toString()),
                  ],
                ),
              ),
            ],
          ),

          Positioned(
            top: -25,
            left: 0,
            right: 0,
            child: Center(
              child: CircleAvatar(
                radius: 70,
                backgroundColor: Colors.white,
                child: CircleAvatar(
                  radius: 68,
                  backgroundImage: image,
                  backgroundColor: Colors.grey.shade200,
                  child: image == null ? child : null,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.title, required this.value});

  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: TextStyle(
              color: Colors.grey.shade700,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        SizedBox(
          width: 170, // adjust to taste
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
          ),
        ),
      ],
    );
  }
}
