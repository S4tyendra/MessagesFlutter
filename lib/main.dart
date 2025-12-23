import 'package:flutter/material.dart';
import 'package:forui/forui.dart';
import 'package:get/get.dart';
import 'screens/screens.dart';

void main() {
  runApp(const MessagesApp());
}

class MessagesApp extends StatelessWidget {
  const MessagesApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Using zinc dark theme for modern look
    final theme = FThemes.zinc.dark;

    return GetMaterialApp(
      title: 'Messages',
      debugShowCheckedModeBanner: false,

      // Forui localization support
      supportedLocales: FLocalizations.supportedLocales,
      localizationsDelegates: const [...FLocalizations.localizationsDelegates],

      // Material theme approximation from forui
      theme: theme.toApproximateMaterialTheme(),
      darkTheme: theme.toApproximateMaterialTheme(),
      themeMode: ThemeMode.dark,

      // Wrap with FAnimatedTheme for forui components
      builder: (context, child) =>
          FAnimatedTheme(data: theme, child: child ?? const SizedBox.shrink()),

      // Default transitions
      defaultTransition: Transition.cupertino,

      // Home screen
      home: const ConversationsScreen(),
    );
  }
}
