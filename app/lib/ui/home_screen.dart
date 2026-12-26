import 'package:kevin_sign_in/kevin_sign_in.dart';
import 'package:material_ui/material_ui.dart';

/// A placeholder first screen. Replace it with the app's own, and keep a way to
/// sign out.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.title, required this.signIn});

  final String title;
  final KevinSignIn signIn;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        actions: [
          TextButton(
            onPressed: () => askToSignOut(context, signIn),
            child: const Text('Sign out'),
          ),
        ],
      ),
      body: const Center(child: Text('Nothing here yet.')),
    );
  }
}
