// The Flutter test app: a home list of the attributes the guide covers, and one screen for each.
// The attributes are listed in entries.dart, and each has a file of its own in attributes/.
//
// The app is left as Flutter makes it. In particular it does not say what language it is in.
//
// To open one screen directly:
//   Android  start the app with the intent extra  entry  set to its name, for example aria-label
//   iOS      launch with the arguments  -entry aria-label
// Either way the native side hands it over on the a11yprobe/launch method channel.

import 'package:flutter/services.dart' show MethodChannel;
import 'package:material_ui/material_ui.dart';

import 'entries.dart';

/// The entry the app was asked to open when it started, if any.
Future<String?> entryFromLaunch() async {
  try {
    return await const MethodChannel('a11yprobe/launch').invokeMethod<String>('entry');
  } catch (_) {
    return null;
  }
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(ProbeApp(await entryFromLaunch()));
}

class ProbeApp extends StatelessWidget {
  const ProbeApp(this.asked, {super.key});
  final String? asked;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ARIA Flutter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: const Color(0xFF0A58CA), brightness: Brightness.light),
      // Starting on an entry's route puts the home list underneath it, so Back still works.
      initialRoute: asked != null && entries.any((e) => e.name == asked) ? '/$asked' : '/',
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
    for (final e in entries) {
      rows.add(ListTile(title: Text(e.name), onTap: () => Navigator.of(context).pushNamed('/${e.name}')));
      rows.add(const Divider(height: 1));
    }
    return Scaffold(
      appBar: AppBar(title: const Text('ARIA Flutter')),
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
      // The app bar gives the screen its Back button and its name.
      appBar: AppBar(title: Text(entry.name)),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 48),
          child: entry.screen(),
        ),
      ),
    );
  }
}
