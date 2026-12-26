import 'package:flutter_test/flutter_test.dart';
import 'package:kevin_sign_in/kevin_sign_in.dart';
import 'package:kevintemplate/ui/app.dart';

void main() {
  testWidgets('the app opens on sign-in, and the demo on the first screen', (tester) async {
    final signIn = KevinSignIn.inMemory(signInSettings);
    addTearDown(signIn.dispose);
    await tester.pumpWidget(KevinApp(signIn: signIn));
    expect(find.text(appTitle), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);

    await tester.tap(find.textContaining('Try the demo'));
    await tester.pumpAndSettle();
    expect(find.text('Nothing here yet.'), findsOneWidget);

    await tester.tap(find.text('Sign out'));
    await tester.pumpAndSettle();
    expect(find.text('Password'), findsOneWidget);
  });
}
