// ==============================
// Global Imports (Barrel File)
// ==============================

// Flutter Basics
export 'package:flutter/material.dart';
export 'package:flutter/services.dart';
 export  'dart:io';


// Responsive
export 'package:flutter_screenutil/flutter_screenutil.dart'
    hide RadiusExtension;
export '../../../../core/widgets/custom_text_button.dart';
export 'package:hotelia/core/localization/strings_manager.dart';
export '../../../../../core/utils/helpers/toast_helper.dart';
export 'package:flutter_riverpod/flutter_riverpod.dart';
export '../../../../injection/service_locator.dart';
export  '../../../../core/services/secure_storage_service.dart';


// Navigation Helpers
export 'package:hotelia/core/utils/helpers/app_navigtion.dart';
export 'package:font_awesome_flutter/font_awesome_flutter.dart';

// Extensions

// Theme & Colors & Styles
export 'package:hotelia/core/theme/app_colors.dart';
export 'package:hotelia/core/resources/styles_manager.dart';
export 'package:hotelia/core/resources/assets_manager.dart';

// Widgets (Global)
export 'package:hotelia/core/widgets/custom_text.dart';
export 'package:hotelia/core/widgets/primary_button.dart';
export 'package:hotelia/core/widgets/custom_text_field.dart';
export 'package:hotelia/core/widgets/custom_gridview.dart';
export 'package:hotelia/core/utils/extensions/extensions.dart';

// Validation
export 'package:hotelia/core/utils/validators.dart';

// State Management (if used)

// Network & API
export 'package:dio/dio.dart';

// Utils
export 'dart:math';

export '../../../../core/constants/app_routes.dart';
