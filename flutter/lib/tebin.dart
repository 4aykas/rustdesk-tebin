import 'package:flutter/material.dart';

/// What makes this build the TEBIN edition; the Rust side is `src/tebin.rs`.
const bool kTebinEdition = true;

const String kTebinSourceUrl = 'https://github.com/4aykas/rustdesk-tebin';

/// Colours of the `tebin` theme 1.8.0 in github.com/4aykas/tebin-style.
/// The ones marked "app" are steps this app needs and the theme does not name.
class Tebin {
  Tebin._();

  static const Color brand = Color(0xFFDA291C);
  static const Color brandDark = Color(0xFFB82217);

  /// Small red text on light and on dark surfaces.
  static const Color brandOnLight = Color(0xFFC7251A);
  static const Color brandOnDark = Color(0xFFEA6359);

  static const Color ink = Color(0xFF292929);
  static const Color muted = Color(0xFF666666);
  static const Color grey = Color(0xFF898D8D);
  static const Color paper = Color(0xFFFCFBF8);
  static const Color card = Color(0xFFF9F9F9);
  static const Color rule = Color(0xFFECECEC);

  /// The theme's darkest light surface: side panel, title bar, borders of cards.
  static const Color cream = Color(0xFFEFEEE9);

  static const Color charcoal = Color(0xFF242424);
  static const Color cardDark = Color(0xFF2E2E2E); // app
  static const Color ruleDark = Color(0xFF3D3D3D); // app
  static const Color mutedDark = Color(0xFFB0B0B0); // app

  /// Errors: brick, so that they do not read as the brand red.
  static const Color brick = Color(0xFFA43F39);
  static const Color brickOnDark = Color(0xFFD07C77);

  /// Accepting a connection and permissions that are on, with white text or icons.
  static const Color success = Color(0xFF1F6F43);

  /// Everyday filled control where the code has no theme at hand: works with white text
  /// on light and dark surfaces.
  static const Color action = Color(0xFF505050); // app

  static const String condensed = 'Roboto Condensed';

  static Color link(Brightness brightness) =>
      brightness == Brightness.dark ? brandOnDark : brandOnLight;

  /// Red is the colour of commitment: only for starting a connection.
  static final ButtonStyle commitButton = ButtonStyle(
    backgroundColor: WidgetStateProperty.resolveWith((states) =>
        states.contains(WidgetState.hovered) ||
                states.contains(WidgetState.pressed)
            ? brandDark
            : brand),
    foregroundColor: const WidgetStatePropertyAll(Colors.white),
  );
}
