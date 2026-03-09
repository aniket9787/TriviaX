import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:triviax/core/theme/app_theme.dart';
import 'package:triviax/core/utils/router.dart';
import 'package:triviax/core/providers/theme_provider.dart';

void main() {
  runApp(
    const ProviderScope(
      child: TriviaXApp(),
    ),
  );
}

class TriviaXApp extends ConsumerWidget {
  const TriviaXApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    final themeMode = ref.watch(themeProvider);
    
    return MaterialApp.router(
      title: 'TriviaX',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeMode,
      routerConfig: router,
    );
  }
}
