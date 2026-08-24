import 'package:flutter/material.dart';

import 'router.dart';
import 'theme/app_theme.dart';

class MovieVaultApp extends StatelessWidget {
  const MovieVaultApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'MovieVault',
      theme: AppTheme.dark,
      routerConfig: appRouter,
      debugShowCheckedModeBanner: false,
    );
  }
}
