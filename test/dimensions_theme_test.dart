import 'package:dimensions_theme/dimensions_theme.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

enum D with SpaceDimensionsMixin { m }

void main() {
  testWidgets('resolves tokens via material_ui Theme', (t) async {
    late BuildContext ctx;
    await t.pumpWidget(
      MaterialApp(
        theme: ThemeData(
          extensions: const [
            DimensionsTheme({D.m: 12}),
          ],
        ),
        home: Builder(
          builder: (c) {
            ctx = c;
            return Column(children: [D.m.h()]);
          },
        ),
      ),
    );
    expect(DimensionsTheme.of(ctx).get(D.m), 12);
    expect(ctx.padding.all(D.m), const EdgeInsets.all(12));
    expect(ctx.borderRadius.circular(D.m), BorderRadius.circular(12));
    expect(t.getSize(find.byType(SizedBox)), const Size(0, 12));
    final l = const DimensionsTheme({
      D.m: 0,
    }).lerp(const DimensionsTheme({D.m: 10}), .5) as DimensionsTheme;
    expect(l.get(D.m), 5);
  });
}
