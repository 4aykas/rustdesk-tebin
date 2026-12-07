import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_hbb/common.dart';
import 'package:flutter_hbb/tebin.dart';
import 'package:flutter_test/flutter_test.dart';

double contrast(Color a, Color b) {
  final x = a.computeLuminance();
  final y = b.computeLuminance();
  return (x > y ? x + 0.05 : y + 0.05) / (x > y ? y + 0.05 : x + 0.05);
}

Color? elevated(ThemeData theme, {required bool text}) {
  final style = theme.elevatedButtonTheme.style!;
  return (text ? style.foregroundColor : style.backgroundColor)
      ?.resolve(<WidgetState>{});
}

void main() {
  test('light surfaces', () {
    final theme = MyTheme.lightTheme;
    expect(theme.scaffoldBackgroundColor, Tebin.paper);
    expect(theme.dialogBackgroundColor, Tebin.paper);
    expect(theme.cardColor, Tebin.card);
    expect(theme.colorScheme.primary, Tebin.brand);
    expect(theme.colorScheme.error, Tebin.brick);
  });

  test('dark surfaces', () {
    final theme = MyTheme.darkTheme;
    expect(theme.scaffoldBackgroundColor, Tebin.charcoal);
    expect(theme.dialogBackgroundColor, Tebin.charcoal);
    expect(theme.cardColor, Tebin.cardDark);
    expect(theme.colorScheme.primary, Tebin.brand);
    expect(theme.colorScheme.error, Tebin.brickOnDark);
  });

  test('the everyday button is ink on light and paper on dark', () {
    expect(elevated(MyTheme.lightTheme, text: false), Tebin.ink);
    expect(elevated(MyTheme.lightTheme, text: true), Tebin.paper);
    expect(elevated(MyTheme.darkTheme, text: false), Tebin.paper);
    expect(elevated(MyTheme.darkTheme, text: true), Tebin.ink);
  });

  test('the Connect button is red with white text', () {
    expect(Tebin.commitButton.backgroundColor?.resolve(<WidgetState>{}),
        Tebin.brand);
    expect(
        Tebin.commitButton.backgroundColor
            ?.resolve(<WidgetState>{WidgetState.hovered}),
        Tebin.brandDark);
    expect(Tebin.commitButton.foregroundColor?.resolve(<WidgetState>{}),
        Colors.white);
  });

  test('small text contrast is at least 4.5', () {
    const pairs = {
      'ink on paper': [Tebin.ink, Tebin.paper],
      'muted on paper': [Tebin.muted, Tebin.paper],
      'brandOnLight on paper': [Tebin.brandOnLight, Tebin.paper],
      'brick on paper': [Tebin.brick, Tebin.paper],
      'paper on charcoal': [Tebin.paper, Tebin.charcoal],
      'mutedDark on cardDark': [Tebin.mutedDark, Tebin.cardDark],
      'brandOnDark on charcoal': [Tebin.brandOnDark, Tebin.charcoal],
      'brickOnDark on charcoal': [Tebin.brickOnDark, Tebin.charcoal],
      'white on brand': [Colors.white, Tebin.brand],
      'white on action': [Colors.white, Tebin.action],
      'white on success': [Colors.white, Tebin.success],
    };
    pairs.forEach((name, pair) {
      expect(contrast(pair[0], pair[1]), greaterThanOrEqualTo(4.5),
          reason: name);
    });
  });

  test('no stock blue in desktop code', () {
    // `flutter test` runs in the package root.
    final stock = RegExp(
        r'0x[0-9a-f]{2}(0071ff|2c8cff|00b6f0|00bfe1|0c6af6|0583ea|0697ea)\b'
        r'|Colors\.(blue|blueAccent|lightBlue)\b',
        caseSensitive: false);
    final found = <String>[];
    for (final file in Directory('lib').listSync(recursive: true)) {
      final path = file.path.replaceAll('\\', '/');
      if (file is! File ||
          !path.endsWith('.dart') ||
          path.startsWith('lib/mobile/') ||
          path.startsWith('lib/web/') ||
          path.startsWith('lib/generated_bridge')) {
        continue;
      }
      final lines = file.readAsLinesSync();
      for (var i = 0; i < lines.length; i++) {
        // The colour a user picks for a tag by its name.
        if (lines[i].trim() == '"blue": Colors.blue,') continue;
        if (stock.hasMatch(lines[i])) found.add('$path:${i + 1}');
      }
    }
    expect(found, isEmpty);
  });
}
