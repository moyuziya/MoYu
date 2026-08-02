# Architecture and data relationships

## Source of truth

The serialized `PrototypeModel` is the authoritative product document. Editor selection, undo history, zoom, and rendered widgets are derived runtime state and must not become competing copies of prototype facts.

## Entity relationships

- `PrototypeModel` owns metadata, `AiContextModel`, ordered pages, and `startPageId`.
- Each `PageModel` owns one `CanvasConfig` and an ordered component collection.
- Each `ComponentModel` owns geometry, stacking order, component-specific properties, semantic metadata, and zero or more interactions.
- `InteractionModel.targetPageId` and `targetComponentId` are references. Parsers may preserve unresolved references, but UI execution must handle them safely.
- `PrototypeProvider.currentPageId` and preview history refer to page IDs; they do not own page data.

Stable IDs are required for cross-page links and reliable AI-assisted edits. Reordering a page or component must not regenerate its ID.

## Persistence boundary

`StorageService` converts the model to and from formatted JSON. Conditional platform adapters persist the JSON:

- desktop/mobile: a file below the application documents directory;
- web: browser local storage.

There is no remote database, account system, telemetry service, or embedded AI API. An external agent collaborates by reading and writing the JSON artifact with the user's permission.

## Compatibility rules

1. Existing documented fields should receive safe defaults when omitted.
2. The v1 single-page shape remains importable until an explicit deprecation is published.
3. New component types must be added to creation, parsing, rendering, the component library, documentation, and round-trip tests together.
4. Unknown component types are skipped rather than substituted with a misleading component.
5. Migrations must preserve stable IDs and valid references whenever possible.

## Extension path

For a new component type:

1. implement a `ComponentModel` subclass with JSON conversion;
2. register it in `ComponentFactory.supportedTypes` and `ComponentFactory.create`;
3. register its parser in `PageModel.parseComponent`;
4. add its editor-library entry and renderer;
5. document its properties in `AI_USAGE_GUIDE.md`;
6. run the round-trip suite and add focused behavior tests.
