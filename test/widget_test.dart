import 'package:flutter_test/flutter_test.dart';
import 'package:desapega_plus/main.dart';

void main() {
  testWidgets('splash avança para boas-vindas com acesso por e-mail após nove segundos', (tester) async {
    await tester.pumpWidget(const DesapegaApp());
    expect(find.text('RENOVE SEU MUNDO'), findsOneWidget);
    await tester.pump(const Duration(seconds: 9));
    await tester.pump();
    expect(find.text('Entrar com e-mail'), findsOneWidget);
    expect(find.text('Entrar como visitante'), findsOneWidget);
    expect(find.text('Continuar com Google'), findsNothing);
  });
}
