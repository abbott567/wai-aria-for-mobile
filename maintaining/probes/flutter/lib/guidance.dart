// The Guidance screen: an entry's documentation, opened from the Guidance button at the top of its screen.
//
// Everything on it comes from assets/guidance.json, which maintaining/build.py writes from the entry's data and
// recordings. The words, the section names and their order are all decided there; this file only draws the blocks
// it is given. To change what the screen says, change the entry's entry.yaml or build.py, rebuild, then rebuild
// the app.

import 'dart:convert';

import 'package:flutter/foundation.dart' show TargetPlatform, defaultTargetPlatform;
import 'package:flutter/services.dart' show rootBundle;
import 'package:material_ui/material_ui.dart';

import 'parts.dart';

/// Every entry's blocks, by the entry's name. Read once, before the app starts.
Map<String, dynamic> _entries = const {};

Future<void> loadGuidance() async {
  try {
    final file = jsonDecode(await rootBundle.loadString('assets/guidance.json')) as Map<String, dynamic>;
    _entries = file['entries'] as Map<String, dynamic>;
  } catch (_) {
    // Without the file every Guidance screen says so; the entries themselves are unaffected.
  }
}

const _code = TextStyle(fontFamily: 'monospace', fontFamilyFallback: ['Menlo', 'Courier'], fontSize: 15, color: Color(0xFF111111));

class GuidanceScreen extends StatelessWidget {
  const GuidanceScreen(this.entry, {super.key});
  final String entry;

  @override
  Widget build(BuildContext context) {
    // A block with an `os` belongs to that phone only.
    final os = defaultTargetPlatform == TargetPlatform.iOS ? 'ios' : 'android';
    final blocks = [
      for (final b in (_entries[entry] as List<dynamic>? ?? const []).cast<Map<String, dynamic>>())
        if (b['os'] == null || b['os'] == os) b,
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('Guidance')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 48),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (blocks.isEmpty) const Text('No guidance was found for this entry.', style: textStyle),
              for (final b in blocks) Padding(padding: const EdgeInsets.only(bottom: 12), child: _draw(b)),
            ],
          ),
        ),
      ),
    );
  }

  /// One block: a heading, a paragraph of runs, the lines of a recording, or small print.
  Widget _draw(Map<String, dynamic> block) {
    switch (block['kind']) {
      case 'heading':
        // A heading level is what both phones announce as a heading; `header: true` alone is not (Flutter 3.50).
        return Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Semantics(headingLevel: 2, child: Text(block['text'] as String, style: headingStyle)),
        );
      case 'small':
        return Variant(block['text'] as String);
      case 'pre':
        return Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(10, 10, 10, 4),
          decoration: BoxDecoration(color: const Color(0xFFEEEEEE), borderRadius: BorderRadius.circular(6)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final line in (block['lines'] as List<dynamic>? ?? const []))
                Padding(padding: const EdgeInsets.only(bottom: 6), child: Text(line as String, style: _code)),
            ],
          ),
        );
      default:
        // One paragraph, with its code in a fixed-width face and its lead-in in bold.
        return Text.rich(
          TextSpan(
            style: textStyle,
            children: [
              for (final run in (block['spans'] as List<dynamic>? ?? const []).cast<Map<String, dynamic>>())
                TextSpan(
                  text: run['text'] as String,
                  style: run['style'] == 'code' ? _code : run['style'] == 'bold' ? const TextStyle(fontWeight: FontWeight.w700) : null,
                ),
            ],
          ),
        );
    }
  }
}
