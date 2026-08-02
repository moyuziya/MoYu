# Contributing to MoYu

Thanks for helping improve MoYu. The project is in early alpha, so small, reviewable changes with tests are especially valuable.

## Before opening a pull request

1. Search existing issues and pull requests for related work.
2. For a large feature or a JSON-format change, open an issue first so the data model and migration path can be agreed before implementation.
3. Do not include real user prototypes, credentials, API keys, private designs, or generated assets whose license is unclear.

## Local setup

```bash
git clone https://github.com/moyuziya/MoYu.git
cd MoYu
flutter pub get
flutter test
```

The repository is currently verified with Flutter 3.27.1 and Dart 3.6.0.

## Making a change

- Create a focused branch from `main`.
- Preserve the JSON data relationships documented in [docs/architecture.md](docs/architecture.md).
- Add or update tests when changing parsing, serialization, state behavior, or the supported component set.
- Keep user-facing text natural and avoid introducing a new hard-coded language without a localization plan.
- Run formatting, static analysis, and tests before opening a pull request:

```bash
dart format --output=none --set-exit-if-changed lib test
flutter analyze
flutter test
```

## JSON compatibility

Prototype JSON is the interoperability boundary between people, MoYu, and external coding agents. A format change should include:

- the reason for the change;
- its effect on existing files;
- a migration or safe default for older data;
- round-trip tests;
- matching updates to examples and `AI_USAGE_GUIDE.md`.

Unknown component types should fail safely without corrupting the rest of a prototype.

## Pull request description

Explain the user-visible outcome, the data-model impact, and the checks you ran. Screenshots are useful for visual changes, but they do not replace behavior and serialization tests.
