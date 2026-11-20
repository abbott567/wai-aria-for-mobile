// The Flutter probe: a home list of the 44 entries of the mapping, and one screen per entry.
// Each screen implements the options the entry's page recommends for Flutter and nothing else.
// Each entry's name matches its folder under src/attributes or src/roles; the build checks that they do.
// An entry's number only sets its place in the list. It is never shown.
//
// Opening one entry directly, for the recorders:
//   Android  the intent extra  entry  set to its name, for example aria-live
//   iOS      the launch arguments  -entry aria-live
// Either way the native side hands it over on the a11yprobe/launch method channel.
// Adding the extra  guidance  set to true, or the argument  -guidance , opens that entry's Guidance screen on top.

import 'package:flutter/services.dart' show MethodChannel;
import 'package:material_ui/material_ui.dart';

import 'entries.dart';
import 'guidance.dart';

/// The entry the recorder asked for when it started the app, if any.
Future<String?> entryFromLaunch() async {
  try {
    return await const MethodChannel('a11yprobe/launch').invokeMethod<String>('entry');
  } catch (_) {
    return null;
  }
}

/// Whether the app was started with a request for that entry's Guidance screen as well.
Future<bool> guidanceFromLaunch() async {
  try {
    return await const MethodChannel('a11yprobe/launch').invokeMethod<bool>('guidance') ?? false;
  } catch (_) {
    return false;
  }
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await loadGuidance();
  runApp(ProbeApp(await entryFromLaunch(), guidance: await guidanceFromLaunch()));
}

class ProbeApp extends StatelessWidget {
  const ProbeApp(this.asked, {this.guidance = false, super.key});
  final String? asked;
  final bool guidance;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ARIA Flutter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: const Color(0xFF0A58CA), brightness: Brightness.light),
      // Starting on an entry's route puts the home list underneath it, so Back still works.
      initialRoute: asked != null && entries.any((e) => e.name == asked) ? '/$asked' : '/',
      // Only when the Guidance screen was asked for as well: the home list, the entry, then its guidance on top.
      // Otherwise the routes are made the usual way, so an ordinary start is exactly as it was.
      onGenerateInitialRoutes: guidance && asked != null && entries.any((e) => e.name == asked)
          ? (_) => [
              MaterialPageRoute<void>(builder: (_) => const Home()),
              MaterialPageRoute<void>(builder: (_) => EntryScreen(entries.firstWhere((e) => e.name == asked))),
              MaterialPageRoute<void>(builder: (_) => GuidanceScreen(asked!)),
            ]
          : null,
      onGenerateRoute: (settings) {
        final name = (settings.name ?? '/').replaceFirst('/', '');
        final match = entries.where((e) => e.name == name);
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => match.isEmpty ? const Home() : EntryScreen(match.first),
        );
      },
    );
  }
}

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    final rows = <Widget>[];
    for (final kind in const ['state', 'role']) {
      rows.add(
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
          child: Semantics(headingLevel: 2, child: Text(kind == 'state' ? 'States and properties' : 'Roles', style: Theme.of(context).textTheme.titleMedium)),
        ),
      );
      for (final e in entries.where((e) => e.kind == kind)) {
        rows.add(ListTile(title: Text(e.name), onTap: () => Navigator.of(context).pushNamed('/${e.name}')));
        rows.add(const Divider(height: 1));
      }
    }
    return Scaffold(
      appBar: AppBar(title: const Text('ARIA Flutter')),
      // A plain column in a scroll view, so every row exists for the recorder, not only the ones on screen.
      body: SafeArea(child: SingleChildScrollView(child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: rows))),
    );
  }
}

class EntryScreen extends StatelessWidget {
  const EntryScreen(this.entry, {super.key});
  final Entry entry;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // The app bar gives the screen its Back button and its name. Guidance opens the entry's documentation; it is
      // not part of the entry, and the recorders leave it out.
      appBar: AppBar(
        title: Text(entry.name),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => GuidanceScreen(entry.name))),
            child: const Text('Guidance'),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 48),
          child: entry.screen(),
        ),
      ),
    );
  }
}
