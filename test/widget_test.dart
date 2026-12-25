import 'package:flutter_test/flutter_test.dart';
import 'package:desapega_plus/main.dart';

void main() {
  testWidgets('splash avança para a tela de boas-vindas após nove segundos', (tester) async {
    await tester.pumpWidget(const DesapegaApp());
    expect(find.text('RENOVE SEU MUNDO'), findsOneWidget);
    await tester.pump(const Duration(seconds: 9));
    await tester.pump();
    expect(find.text('Coisas incríveis\nmerecem uma\nsegunda história.'), findsOneWidget);
  });
}
