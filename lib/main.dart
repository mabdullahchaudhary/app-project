import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Tumhare actual folders ke imports (Ensure paths exactly match)
import 'core/theme/app_theme.dart';
import 'core/theme/theme_provider.dart';
import 'features/auth/presentation/screens/login_screen.dart';

void main() {
  // ProviderScope add karna zaroori hai Riverpod chalane ke liye
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // ThemeProvider ko listen kar raha hai
    final themeMode = ref.watch(themeProvider);

    return MaterialApp(
      title: 'DevTalk',
      debugShowCheckedModeBanner:
          false, // Right side ka "Debug" banner hata dega
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode:
          themeMode, // Yeh button dabane par automatically theme change karega
      home:
          const LoginScreen(), // Direct login screen call kar li (Error Fixed)
    );
  }
}
