// The small pieces every screen uses for its captions, layout and styling. Nothing here is an example: what a screen
// tests is written out in full in its own file, in attributes/.

import React from 'react';
import {StyleSheet, Text, View} from 'react-native';

/** The caption above an example. The text is the example's name on the attribute's page. */
export function Caption({name}: {name: string}) {
  return <Text style={styles.caption}>{name}</Text>;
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
  caption: {fontSize: 13, color: '#666'},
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
