// The Guidance screen: an entry's documentation, opened from the Guidance button at the top of its screen.
//
// Everything on it comes from guidance.json, which maintaining/build.py writes from the entry's data and
// recordings. The words, the section names and their order are all decided there; this file only draws the blocks
// it is given. To change what the screen says, change the entry's data files or build.py, rebuild, then rebuild
// the app.
//
// This file is not called guidance.tsx on purpose. Metro tries .json before .tsx, so an import of './guidance'
// would fetch the data file in place of this one, and the screen would crash on opening.

import React, {useEffect, useRef} from 'react';
import {AccessibilityInfo, findNodeHandle, Platform, Pressable, ScrollView, StyleSheet, Text, View} from 'react-native';
import guidance from './guidance.json';
import {styles} from './parts';

/** A stretch of a paragraph. `style` is "code", "bold" or empty. */
type Run = {text: string; style: string};
/** One thing to draw. A block with an `os` belongs to that phone only. */
type Block = {kind: 'heading' | 'text' | 'pre' | 'small'; text?: string; spans?: Run[]; lines?: string[]; os?: string};

const all = (guidance as unknown as {entries: Record<string, Block[]>}).entries;

function Drawn({block}: {block: Block}) {
  switch (block.kind) {
    case 'heading':
      return (
        <Text role="heading" style={[styles.heading, own.heading]}>
          {block.text}
        </Text>
      );
    case 'small':
      return <Text style={styles.variant}>{block.text}</Text>;
    case 'pre':
      return (
        <View style={own.pre}>
          {(block.lines ?? []).map((line, i) => (
            <Text key={i} style={own.code}>
              {line}
            </Text>
          ))}
        </View>
      );
    default:
      // One paragraph, with its code in a fixed-width face and its lead-in in bold.
      return (
        <Text style={styles.text}>
          {(block.spans ?? []).map((run, i) => (
            <Text key={i} style={run.style === 'code' ? own.code : run.style === 'bold' ? own.bold : undefined}>
              {run.text}
            </Text>
          ))}
        </Text>
      );
  }
}

export function GuidanceScreen({entry, back}: {entry: string; back: () => void}) {
  const title = useRef<React.ComponentRef<typeof Text>>(null);
  // A new screen in the same window: move the screen reader to its heading, as a pushed screen would.
  useEffect(() => {
    const node = findNodeHandle(title.current);
    if (node) {
      AccessibilityInfo.setAccessibilityFocus(node);
    }
  }, []);
  const blocks = (all[entry] ?? []).filter(b => !b.os || b.os === Platform.OS);
  return (
    <View style={styles.fill}>
      <View style={styles.bar}>
        <Pressable role="button" aria-label="Back" onPress={back} hitSlop={8} style={styles.back}>
          <Text style={styles.backArrow}>‹</Text>
        </Pressable>
        <Text ref={title} role="heading" style={styles.screenTitle}>
          Guidance
        </Text>
      </View>
      <ScrollView contentContainerStyle={styles.page}>
        {blocks.length === 0 ? <Text style={styles.text}>No guidance was found for this entry.</Text> : null}
        {blocks.map((block, i) => (
          <Drawn key={i} block={block} />
        ))}
      </ScrollView>
    </View>
  );
}

const mono = Platform.select({ios: 'Menlo', default: 'monospace'});

const own = StyleSheet.create({
  heading: {paddingTop: 8},
  pre: {backgroundColor: '#eeeeee', borderRadius: 6, padding: 10, gap: 6},
  code: {fontFamily: mono, fontSize: 15, color: '#111'},
  bold: {fontWeight: '700'},
});
