// The small pieces every screen uses.

import React from 'react';
import {Pressable, StyleSheet, Text, View} from 'react-native';

/** The props that make something pressable. */
export function tap(onPress: () => void) {
  return {onPress};
}

/** A plain button: a Pressable with the button role. */
export function Btn({label, onPress, ...rest}: {label: string; onPress?: () => void} & React.ComponentProps<typeof Pressable>) {
  return (
    <Pressable role="button" {...tap(onPress ?? (() => {}))} style={styles.button} {...rest}>
      <Text style={styles.buttonText}>{label}</Text>
    </Pressable>
  );
}

/** The caption above an example, where a screen has more than one. The text is the option's name on the attribute's page. */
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
  homeRow: {paddingVertical: 14, borderBottomWidth: StyleSheet.hairlineWidth, borderBottomColor: '#bbb'},
  homeRowText: {fontSize: 17, color: '#111'},
  bar: {flexDirection: 'row', alignItems: 'center', paddingHorizontal: 8, paddingVertical: 6, gap: 4},
  back: {width: 44, height: 44, alignItems: 'center', justifyContent: 'center'},
  backArrow: {fontSize: 34, lineHeight: 38, color: '#0a58ca'},
  screenTitle: {fontSize: 22, fontWeight: '600', color: '#111'},
  grow: {flex: 1},
  button: {alignSelf: 'flex-start', backgroundColor: '#e7efff', borderRadius: 8, paddingHorizontal: 14, paddingVertical: 10, minHeight: 44, justifyContent: 'center'},
  buttonText: {fontSize: 17, color: '#0a58ca'},
  variant: {fontSize: 13, color: '#666'},
  icon: {width: 24, height: 24},
  lens: {width: 16, height: 16, borderRadius: 8, borderWidth: 2, borderColor: '#0a58ca'},
  handle: {position: 'absolute', left: 13, top: 17, width: 10, height: 2, backgroundColor: '#0a58ca', transform: [{rotate: '45deg'}]},
  row: {flexDirection: 'row', alignItems: 'center', gap: 8, flexWrap: 'wrap'},
  text: {fontSize: 17, color: '#111'},
  inputShort: {minWidth: 120},
  star: {width: 24, height: 24},
  arrow: {width: 9, height: 9, borderRightWidth: 2, borderBottomWidth: 2, borderColor: '#0a58ca'},
  input: {borderWidth: 1, borderColor: '#888', borderRadius: 6, paddingHorizontal: 10, paddingVertical: 8, fontSize: 17, minWidth: 220, color: '#111'},
});
