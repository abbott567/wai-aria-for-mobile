// The React Native probe: a home list of the 44 entries of the mapping, and one screen per entry.
// Each screen implements the options the entry's page recommends for React Native and nothing else.
// Each entry's name matches its folder under src/attributes or src/roles; the build checks that they do.
// An entry's number only sets its place in the list. It is never shown.
//
// Opening one entry directly, for the recorders:
//   iOS      launch arguments  -entry aria-live      (read through Settings, which sees launch arguments)
//   Android  a VIEW intent with the data URL  a11yprobe://aria-live   (read through Linking)
// To open that entry's Guidance screen on top, so it can be checked without a tap:
//   iOS      add  -guidance YES          Android  use  a11yprobe://aria-live/guidance

import React, {useEffect, useRef, useState} from 'react';
import {AccessibilityInfo, BackHandler, findNodeHandle, Linking, Platform, Pressable, ScrollView, Settings, StatusBar, Text, View} from 'react-native';
import {SafeAreaProvider, SafeAreaView} from 'react-native-safe-area-context';
import {entries, Entry} from './entries';
import {GuidanceScreen} from './guidance-screen';
import {styles} from './parts';

function entryFromLaunch(): string | null {
  if (Platform.OS !== 'ios') {
    return null;
  }
  const name = Settings.get('entry');
  return typeof name === 'string' && entries.some(e => e.name === name) ? name : null;
}

/** On iOS, launching with  -guidance YES  after  -entry  opens that entry's Guidance screen, so it can be checked without a tap. */
function guidanceFromLaunch(): boolean {
  return Platform.OS === 'ios' && !!Settings.get('guidance');
}

function Home({open}: {open: (name: string) => void}) {
  return (
    <ScrollView contentContainerStyle={styles.page}>
      <Text role="heading" style={styles.appTitle}>
        ARIA RN
      </Text>
      {(['state', 'role'] as const).map(kind => (
        <View key={kind}>
          <Text role="heading" style={styles.groupTitle}>
            {kind === 'state' ? 'States and properties' : 'Roles'}
          </Text>
          {entries
            .filter(e => e.kind === kind)
            .map(e => (
              <Pressable key={e.name} role="button" onPress={() => open(e.name)} style={styles.homeRow}>
                <Text style={styles.homeRowText}>{e.name}</Text>
              </Pressable>
            ))}
        </View>
      ))}
    </ScrollView>
  );
}

function EntryScreen({entry, back, guidance}: {entry: Entry; back: () => void; guidance: () => void}) {
  const title = useRef<React.ComponentRef<typeof Text>>(null);
  // A new screen in the same window: move the screen reader to its heading, as a pushed screen would.
  useEffect(() => {
    const node = findNodeHandle(title.current);
    if (node) {
      AccessibilityInfo.setAccessibilityFocus(node);
    }
  }, []);
  const Screen = entry.screen;
  return (
    <View style={styles.fill}>
      <View style={styles.bar}>
        <Pressable role="button" aria-label="Back" onPress={back} hitSlop={8} style={styles.back}>
          <Text style={styles.backArrow}>‹</Text>
        </Pressable>
        <Text ref={title} role="heading" style={[styles.screenTitle, styles.grow]}>
          {entry.name}
        </Text>
        {/* Opens the entry's documentation. It is not part of the entry, and the recorders leave it out. */}
        <Pressable role="button" onPress={guidance} hitSlop={8} style={styles.barButton}>
          <Text style={styles.buttonText}>Guidance</Text>
        </Pressable>
      </View>
      <ScrollView contentContainerStyle={styles.page}>
        <Screen />
      </ScrollView>
    </View>
  );
}

export default function App() {
  const [open, setOpen] = useState<string | null>(entryFromLaunch);
  // True while the open entry's Guidance screen is showing in place of the entry itself.
  const [guidance, setGuidance] = useState(guidanceFromLaunch);
  useEffect(() => {
    if (Platform.OS === 'android') {
      Linking.getInitialURL().then(url => {
        const [name, extra] = url ? url.replace(/^a11yprobe:\/\//, '').split('/') : [null, null];
        if (name && entries.some(e => e.name === name)) {
          setOpen(name);
          setGuidance(extra === 'guidance');
        }
      });
    }
  }, []);
  useEffect(() => {
    const sub = BackHandler.addEventListener('hardwareBackPress', () => {
      if (guidance) {
        setGuidance(false);
        return true;
      }
      if (open) {
        setOpen(null);
        return true;
      }
      return false;
    });
    return () => sub.remove();
  }, [open, guidance]);
  const entry = entries.find(e => e.name === open);
  const screen = !entry ? (
    <Home open={setOpen} />
  ) : guidance ? (
    <GuidanceScreen entry={entry.name} back={() => setGuidance(false)} />
  ) : (
    <EntryScreen entry={entry} back={() => setOpen(null)} guidance={() => setGuidance(true)} />
  );
  return (
    <SafeAreaProvider>
      <StatusBar barStyle="dark-content" />
      <SafeAreaView style={styles.fill}>{screen}</SafeAreaView>
    </SafeAreaProvider>
  );
}
