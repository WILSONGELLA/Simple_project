import 'dart:io';
import 'package:flutter/material.dart';

/// Current selected bottom nav page index
final ValueNotifier<int> selectedPageNotifier = ValueNotifier<int>(0);

/// Shared profile image — updating this rebuilds every ProfileAvatar
final ValueNotifier<File?> profileImageNotifier = ValueNotifier<File?>(null);
