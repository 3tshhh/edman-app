import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';

class HotlinePage extends StatelessWidget {
  const HotlinePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgApp,
      appBar: AppBar(
        backgroundColor: AppColors.brand,
        foregroundColor: Colors.white,
        centerTitle: true,
        title: Text(
          'رقم الخط الساخن',
          style: AppTextStyles.titleMedium.copyWith(color: Colors.white),
        ),
      ),
      body: const Center(
        child: Text('رقم الخط الساخن'),
      ),
    );
  }
}
