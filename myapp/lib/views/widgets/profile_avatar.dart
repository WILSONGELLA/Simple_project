import 'dart:io';
import 'package:flutter/material.dart';
import '../../data/notifiers.dart';

class ProfileAvatar extends StatelessWidget {
  final double radius;
  final bool showEditBadge;
  final VoidCallback? onTap;

  const ProfileAvatar({
    super.key,
    this.radius = 28,
    this.showEditBadge = true,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<File?>(
      valueListenable: profileImageNotifier,
      builder: (context, file, _) {
        return GestureDetector(
          onTap: onTap,
          child: Stack(
            children: [
              CircleAvatar(
                radius: radius,
                backgroundImage: const AssetImage('assets/Picture5.jpg')
               
              ),
              if (showEditBadge)
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFF3A3B3C),
                      shape: BoxShape.circle,
                      border: Border.all(
                          color: const Color(0xFF18191A), width: 2),
                    ),
                    padding: const EdgeInsets.all(4),
                    child: const Icon(Icons.camera_alt,
                        size: 14, color: Colors.white),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

/// Opens the gallery 
/*Future<void> pickProfileImage() async {
  final picker = ImagePicker();
  final picked = await picker.pickImage(
      source: ImageSource.gallery, imageQuality: 85);
  if (picked != null) {
    profileImageNotifier.value = File(picked.path);
  }
}*/


