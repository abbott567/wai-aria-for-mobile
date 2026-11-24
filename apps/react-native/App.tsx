// The React Native test app: a home list of the attributes the guide covers, and one screen for each.
// The attributes are listed in entries.tsx, and each has a file of its own in attributes/.
//
// To open one screen directly on iOS, launch with the arguments  -entry aria-label

import React, {useEffect, useRef, useState} from 'react';
import {AccessibilityInfo, BackHandler, findNodeHandle, Platform, Pressable, ScrollView, Settings, StatusBar, Text, View} from 'react-native';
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
        ARIA RN
      </Text>
      {entries.map(e => (
        <Pressable key={e.name} role="button" onPress={() => open(e.name)} style={styles.homeRow}>
          <Text style={styles.homeRowText}>{e.name}</Text>
        </Pressable>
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
        <Text ref={title} role="heading" style={[styles.screenTitle, styles.grow]}>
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
  const screen = !entry ? <Home open={setOpen} /> : <EntryScreen entry={entry} back={() => setOpen(null)} />;
  return (
    <SafeAreaProvider>
      <StatusBar barStyle="dark-content" />
      <SafeAreaView style={styles.fill}>{screen}</SafeAreaView>
    </SafeAreaProvider>
  );
}
