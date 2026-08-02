import 'package:flutter_test/flutter_test.dart';
import 'package:mo/models/interaction_model.dart';
import 'package:mo/models/page_model.dart';
import 'package:mo/services/component_factory.dart';

void main() {
  test('all supported component types survive a JSON round trip', () {
    expect(ComponentFactory.supportedTypes, hasLength(38));

    for (final type in ComponentFactory.supportedTypes) {
      final original = ComponentFactory.create(
        type,
        position: const Offset(24, 48),
      )
        ..semanticLabel = 'Example $type'
        ..componentGroup = 'example'
        ..interactions = const [
          InteractionModel(
            trigger: 'tap',
            action: 'navigate',
            targetPageId: 'details',
          ),
        ];

      final restored = PageModel.parseComponent(original.toJson());

      expect(restored, isNotNull, reason: 'Failed to parse $type');
      expect(restored!.type, type);
      expect(restored.position, const Offset(24, 48));
      expect(restored.semanticLabel, 'Example $type');
      expect(restored.componentGroup, 'example');
      expect(restored.interactions, hasLength(1));
      expect(restored.interactions.single.targetPageId, 'details');
    }
  });

  test('unknown component types are ignored safely', () {
    expect(
      PageModel.parseComponent({
        'id': 'unknown',
        'type': 'not_supported',
        'position': {'x': 0, 'y': 0},
        'size': {'width': 1, 'height': 1},
      }),
      isNull,
    );
  });
}
