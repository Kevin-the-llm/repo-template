import 'package:kevin_sign_in/kevin_sign_in.dart';
import 'package:material_ui/material_ui.dart';

import 'home_screen.dart';

const appTitle = 'Kevin Template';

/// What the sign-in has to know about this app. Set serviceName once Kevin's
/// server lists the app's own server.
const signInSettings = SignInSettings(appName: appTitle);

/// The whole app: its theme, light and dark, and its first screen.
class KevinApp extends StatelessWidget {
  const KevinApp({super.key, required this.signIn});

  final KevinSignIn signIn;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: appTitle,
      theme: _themeFor(Brightness.light),
      darkTheme: _themeFor(Brightness.dark),
      home: SignInGate(
        signIn: signIn,
        buildApp: (context, session) => HomeScreen(title: appTitle, signIn: signIn),
        buildDemo: (context) => HomeScreen(title: appTitle, signIn: signIn),
      ),
    );
  }

  ThemeData _themeFor(Brightness brightness) {
    return ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF17616B),
        brightness: brightness,
      ),
      fontFamily: 'Nunito',
    );
  }
}
