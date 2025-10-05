## zt_ui

Reusable Flutter UI components for building consistent, modern interfaces across Zenify Trip projects (and beyond). The package provides polished widgets like buttons, text fields with basic validation, and user cards/tiles that adapt to your app theme.

### Features
- **ZTUIButton**: Primary action button with variants (`info`, `success`, `warning`, `error`), loading state, optional leading icon, and width constraint.
- **ZTUITextField**: Text field with types (`normal`, `email`, `password`), inline validation, toggleable password visibility, and prefix icon support.
- **ZTUIUserCard**: Card layout showing a user's avatar, name, and email with an optional overflow action.
- **ZTUIUserTile**: Compact list-tile style user item with avatar, name, subtitle, and tap callback.
- **Theme-aware**: Respects your app's `ColorScheme` and text styles.

### Getting started
Add the dependency to your `pubspec.yaml` and run `flutter pub get`.

```yaml
dependencies:
  zt_ui: ^0.0.1
```

Import the package:

```dart
import 'package:zt_ui/zt_ui.dart';
```

### Usage

#### ZTUIButton
```dart
ZTUIButton(
  type: ZtButtonType.info,
  label: 'Continue',
  isLoading: false,
  leadingIcon: Icons.arrow_forward,
  onPressed: () {
    // Handle tap
  },
)
```

#### ZTUITextField
```dart
ZTUITextField(
  type: ZtTextFieldType.email,
  label: 'Email',
  hint: 'you@example.com',
  prefixIcon: Icons.email,
  onChanged: (value) {
    // React to changes
  },
)
```

#### ZTUIUserCard
```dart
ZTUIUserCard(
  name: 'Ada Lovelace',
  email: 'ada@zenify.com',
  imageUrl: 'https://example.com/avatar.png',
)
```

#### ZTUIUserTile
```dart
ZTUIUserTile(
  name: 'Alan Turing',
  subtitle: 'Computer Scientist',
  onTap: () {
    // Navigate or perform action
  },
)
```

### Example app
See the `/example` directory for a runnable Flutter app demonstrating these widgets on Android, iOS, web, desktop, and more.

### Contributing
Issues and pull requests are welcome. Please ensure changes include relevant tests and follow Flutter lints.

### License
This project is licensed under the terms of the LICENSE file included in the repository.
