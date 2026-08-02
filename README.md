# MoYu

[![CI](https://github.com/moyuziya/MoYu/actions/workflows/ci.yml/badge.svg)](https://github.com/moyuziya/MoYu/actions/workflows/ci.yml)
![Flutter 3.27.1](https://img.shields.io/badge/Flutter-3.27.1-02569B?logo=flutter)
![Project status: alpha](https://img.shields.io/badge/status-alpha-orange)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

MoYu is an offline-first visual prototype editor built for collaboration between people and AI coding agents. The editor and an agent work on the same portable JSON document: the agent can generate or revise a product flow, while a person can refine it visually and pass the result back without losing structure.

中文简介：MoYu 是一个面向人类与 AI 协作的本地优先原型编辑器。AI 通过 JSON 创建和修改原型，用户通过可视化界面调整页面、组件和交互，两者共享同一份可版本管理的数据。

> Project status: early alpha. The JSON format is usable today, but breaking changes may still occur before 1.0. Issues and focused contributions are welcome.

![MoYu editor showing the component library, phone canvas, property panel, and page strip](docs/editor-overview.png)

## Why MoYu

Image-only mockups are difficult for coding agents to edit reliably, while generated UI code is often too early for product exploration. MoYu keeps the intermediate artifact explicit and machine-readable:

1. An agent creates or updates a prototype JSON file.
2. A person opens it in MoYu and adjusts the design visually.
3. The agent reads the same file and continues from the human edits.
4. The agreed prototype can guide implementation in the target stack.

## Current capabilities

- 38 component types across basic elements, forms, navigation, data display, feedback, and layout
- Multi-page prototypes with configurable canvases and page ordering
- Component position, size, stacking order, semantic labels, and logical groups
- Tap/hover/long-press interaction metadata and linked-page preview flows
- Embedded AI context for goals, design tokens, page relationships, and component conventions
- Local JSON persistence on desktop and browser local storage on web
- Flutter targets for macOS, Windows, Linux, web, iOS, and Android
- Backward-compatible import for the original single-page JSON shape

The authoritative component list lives in [`ComponentFactory.supportedTypes`](lib/services/component_factory.dart) and is checked by automated tests.

## Quick start

### Requirements

- Flutter 3.27.1 (stable)
- Dart 3.6.0 or a compatible version accepted by `pubspec.yaml`

### Run locally

```bash
git clone https://github.com/moyuziya/MoYu.git
cd MoYu
flutter pub get
flutter run -d macos
```

Other useful targets:

```bash
flutter run -d chrome
flutter run -d windows
flutter run -d linux
```

## Try the shared JSON workflow

1. Copy [`examples/two-page-flow.json`](examples/two-page-flow.json) to the platform-specific MoYu prototype location described in [AI_USAGE_GUIDE.md](AI_USAGE_GUIDE.md).
2. Open MoYu and load the prototype.
3. Change a label, component position, or page relationship in the editor and save it.
4. Inspect the saved JSON diff or give the file to an AI coding agent for the next iteration.

The full schema walkthrough, component properties, and agent workflow are documented in [AI_USAGE_GUIDE.md](AI_USAGE_GUIDE.md).

## Architecture

MoYu keeps the prototype document as the source of truth. Providers expose editor state, while platform-specific storage adapters persist the serialized model.

```text
PrototypeModel
├── AiContextModel
└── PageModel[]
    ├── CanvasConfig
    └── ComponentModel[]
        └── InteractionModel[]

JSON file / browser storage
        ↕
StorageService → PrototypeProvider → editor and preview UI
```

See [docs/architecture.md](docs/architecture.md) for data ownership, compatibility, and extension rules.

## Development

```bash
dart format --output=none --set-exit-if-changed lib test
flutter analyze
flutter test
```

CI runs the same checks on pull requests and pushes to `main`. Please read [CONTRIBUTING.md](CONTRIBUTING.md) before proposing a change and [SECURITY.md](SECURITY.md) before reporting a vulnerability.

## Roadmap

- Publish a versioned JSON schema and migration fixtures
- Add richer keyboard and accessibility coverage
- Add reusable component presets and design-system validation
- Improve import diagnostics instead of silently skipping malformed data
- Package signed desktop builds after the editor reaches beta quality

The roadmap is intentionally small. Adoption signals and contributor feedback will determine which items move forward.

## License

MoYu is available under the [MIT License](LICENSE).
