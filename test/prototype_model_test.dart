import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:mo/models/prototype_model.dart';

void main() {
  test('the documented example imports with stable relationships', () {
    final source = jsonDecode(
      File('examples/two-page-flow.json').readAsStringSync(),
    ) as Map<String, dynamic>;

    final prototype = PrototypeModel.fromJson(source);

    expect(prototype.id, 'example_two_page_flow');
    expect(prototype.startPageId, 'page_sign_in');
    expect(prototype.pages, hasLength(2));
    expect(prototype.aiContext.pageRelations.single['to'], 'page_confirmation');

    final continueButton = prototype.pages.first.components
        .firstWhere((component) => component.id == 'button_continue');
    expect(continueButton.semanticLabel, 'Continue to confirmation');
    expect(continueButton.componentGroup, 'sign_in_form');
    expect(
        continueButton.interactions.single.targetPageId, 'page_confirmation');

    final restored = PrototypeModel.fromJson(prototype.toJson());
    expect(restored.pages, hasLength(2));
    expect(restored.startPageId, 'page_sign_in');
    expect(
      restored.pages.first.components
          .firstWhere((component) => component.id == 'button_continue')
          .interactions
          .single
          .targetPageId,
      'page_confirmation',
    );
  });

  test('the legacy single-page format remains importable', () {
    final prototype = PrototypeModel.fromJson({
      'id': 'legacy',
      'name': 'Legacy prototype',
      'canvas': {'width': 320, 'height': 640},
      'components': <Map<String, dynamic>>[],
      'metadata': {'description': 'Imported from v1'},
    });

    expect(prototype.id, 'legacy');
    expect(prototype.version, '2.0.0');
    expect(prototype.description, 'Imported from v1');
    expect(prototype.pages, hasLength(1));
    expect(prototype.pages.single.canvas.width, 320);
  });
}
