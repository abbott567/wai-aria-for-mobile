// The A11y probe for React Native: a home list of the 44 entries of the mapping, and one screen per entry.
// Each screen implements the options the entry's page recommends for React Native and nothing else.
// Each entry's name matches its folder under maintaining/entries; the build checks that they do.
// An entry's number only sets its place in the list. It is never shown.
//
// Opening one entry directly, for the recorders:
//   iOS      launch arguments  -entry aria-live      (read through Settings, which sees launch arguments)
//   Android  a VIEW intent with the data URL  a11yprobe://aria-live   (read through Linking)

import React, {useEffect, useRef, useState} from 'react';
import {AccessibilityInfo, BackHandler, findNodeHandle, Linking, Platform, Pressable, ScrollView, Settings, StatusBar, Text, View} from 'react-native';
import {SafeAreaProvider, SafeAreaView} from 'react-native-safe-area-context';
import {entries, Entry} from './entries';
import {styles} from './parts';

function entryFromLaunch(): string | null {
  if (Platform.OS !== 'ios') {
    return null;
  }
  const name = Settings.get('entry');
  return typeof name === 'string' && entries.some(e => e.name === name) ? name : null;
}

function Home({open}: {open: (name: string) => void}) {
  return (
    <ScrollView contentContainerStyle={styles.page}>
      <Text role="heading" style={styles.appTitle}>
        A11y probe RN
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

function EntryScreen({entry, back}: {entry: Entry; back: () => void}) {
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
        <Text ref={title} role="heading" style={styles.screenTitle}>
          {entry.name}
        </Text>
      </View>
      <ScrollView contentContainerStyle={styles.page}>
        <Screen />
      </ScrollView>
    </View>
  );
}

export default function App() {
  const [open, setOpen] = useState<string | null>(entryFromLaunch);
  useEffect(() => {
    if (Platform.OS === 'android') {
      Linking.getInitialURL().then(url => {
        const name = url ? url.replace(/^a11yprobe:\/\//, '') : null;
        if (name && entries.some(e => e.name === name)) {
          setOpen(name);
        }
      });
    }
  }, []);
  useEffect(() => {
    const sub = BackHandler.addEventListener('hardwareBackPress', () => {
      if (open) {
        setOpen(null);
        return true;
      }
      return false;
    });
    return () => sub.remove();
  }, [open]);
  const entry = entries.find(e => e.name === open);
  return (
    <SafeAreaProvider>
      <StatusBar barStyle="dark-content" />
      <SafeAreaView style={styles.fill}>{entry ? <EntryScreen entry={entry} back={() => setOpen(null)} /> : <Home open={setOpen} />}</SafeAreaView>
    </SafeAreaProvider>
  );
}
