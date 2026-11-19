// The small pieces every screen uses.

import React from 'react';
import {Platform, Pressable, Settings, StyleSheet, Text, View} from 'react-native';

// True when the iOS recorder launched the app. VoiceOver activates a Pressable with a simulated touch, which the
// recorder's driver cannot make, so in that mode each control also answers the accessibility activate call.
// Nothing a person hears changes.
const recording = Platform.OS === 'ios' && !!Settings.get('probe');

/** The props that make something pressable, by finger and, when recording, by the driver. */
export function tap(onPress: () => void) {
  return recording ? {onPress, onAccessibilityTap: onPress} : {onPress};
}

/** A plain button: a Pressable with the button role, which is what the button entry recommends. */
export function Btn({label, onPress, ...rest}: {label: string; onPress?: () => void} & React.ComponentProps<typeof Pressable>) {
  return (
    <Pressable role="button" {...tap(onPress ?? (() => {}))} style={styles.button} {...rest}>
      <Text style={styles.buttonText}>{label}</Text>
    </Pressable>
  );
}

/**
 * Says which of the page's options the next component implements, where React Native has more than one.
 * The text is the option's name on the entry page.
 */
export function Variant({name}: {name: string}) {
  return <Text style={styles.variant}>{name}</Text>;
}

export function Row({children}: {children: React.ReactNode}) {
  return <View style={styles.row}>{children}</View>;
}

export const styles = StyleSheet.create({
  fill: {flex: 1, backgroundColor: '#ffffff'},
  page: {paddingHorizontal: 16, paddingBottom: 48, gap: 12},
  appTitle: {fontSize: 24, fontWeight: '600', paddingVertical: 12, color: '#111'},
  groupTitle: {fontSize: 17, fontWeight: '600', paddingTop: 12, paddingBottom: 4, color: '#111'},
  homeRow: {paddingVertical: 14, borderBottomWidth: StyleSheet.hairlineWidth, borderBottomColor: '#bbb'},
  homeRowText: {fontSize: 17, color: '#111'},
  bar: {flexDirection: 'row', alignItems: 'center', paddingHorizontal: 8, paddingVertical: 6, gap: 4},
  back: {width: 44, height: 44, alignItems: 'center', justifyContent: 'center'},
  backArrow: {fontSize: 34, lineHeight: 38, color: '#0a58ca'},
  screenTitle: {fontSize: 22, fontWeight: '600', color: '#111'},
  grow: {flex: 1},
  barButton: {minHeight: 44, paddingHorizontal: 8, justifyContent: 'center'},
  button: {alignSelf: 'flex-start', backgroundColor: '#e7efff', borderRadius: 8, paddingHorizontal: 14, paddingVertical: 10, minHeight: 44, justifyContent: 'center'},
  buttonText: {fontSize: 17, color: '#0a58ca'},
  variant: {fontSize: 13, color: '#666'},
  row: {flexDirection: 'row', alignItems: 'center', gap: 8, flexWrap: 'wrap'},
  text: {fontSize: 17, color: '#111'},
  input: {borderWidth: 1, borderColor: '#888', borderRadius: 6, paddingHorizontal: 10, paddingVertical: 8, fontSize: 17, minWidth: 220, color: '#111'},
  error: {fontSize: 14, color: '#b00020'},
  selected: {backgroundColor: '#cfe0ff'},
  track: {width: 220, height: 12, backgroundColor: '#ccc', borderRadius: 6},
  fill40: {width: '40%', height: 12, backgroundColor: '#0a58ca', borderRadius: 6},
  rule: {height: StyleSheet.hairlineWidth, backgroundColor: '#888', alignSelf: 'stretch'},
  sheet: {flex: 1, justifyContent: 'center', padding: 24, backgroundColor: '#0006'},
  card: {backgroundColor: '#fff', borderRadius: 12, padding: 20, gap: 12},
  heading: {fontSize: 20, fontWeight: '600', color: '#111'},
  picture: {width: 80, height: 40, backgroundColor: '#c33333'},
  dot: {width: 16, height: 16, borderRadius: 8, backgroundColor: '#999'},
});
