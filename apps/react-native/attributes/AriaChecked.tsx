// The aria-checked screen. Each example sits between its markers, which carry its caption. An example with state has
// two marked parts: its state here at the top, and its control further down.

import React, {useState} from 'react';
import {Pressable, Text} from 'react-native';
import {Caption, styles} from '../parts';

export function AriaChecked() {
  // example: Checked or unchecked
  const [agreed, setAgreed] = useState(true);
  // end example

  // example: Indeterminate
  const [selectAll, setSelectAll] = useState<boolean | 'mixed'>('mixed');
  // end example

  // example: Don't: leave the state off
  const [remember, setRemember] = useState(true);
  // end example

  return (
    <>
      <Caption name="Checked or unchecked" />

      {/* example: Checked or unchecked */}
      <Pressable role="checkbox" aria-checked={agreed} onPress={() => setAgreed(!agreed)} style={styles.row}>
        <Text aria-hidden style={styles.text}>
          {agreed ? '☑' : '☐'}
        </Text>
        <Text style={styles.text}>Agree to terms</Text>
      </Pressable>
      {/* end example */}

      {/* Indeterminate to start with. A press checks it, and after that it checks and unchecks. The label is given
          outright: for "mixed", Android builds the description from the label prop and the word "mixed"; with no
          label prop TalkBack read only "mixed, tick box" (React Native 0.88). */}
      <Caption name="Indeterminate" />

      {/* example: Indeterminate */}
      <Pressable
        role="checkbox"
        aria-checked={selectAll}
        aria-label="Select all"
        onPress={() => setSelectAll(selectAll !== true)}
        style={styles.row}>
        <Text aria-hidden style={styles.text}>
          {selectAll === 'mixed' ? '▭' : selectAll ? '☑' : '☐'}
        </Text>
        <Text style={styles.text}>Select all</Text>
      </Pressable>
      {/* end example */}

      <Caption name="Not set" />

      {/* example: Not set */}
      <Pressable role="button" onPress={() => {}} style={styles.button}>
        <Text style={styles.buttonText}>Read the terms</Text>
      </Pressable>
      {/* end example */}

      {/* A mistake, shown on purpose so that it can be heard: the checkmark is drawn, but no role or state is given. */}
      <Caption name="Don't: leave the state off" />

      {/* example: Don't: leave the state off */}
      <Pressable onPress={() => setRemember(!remember)} style={styles.row}>
        <Text aria-hidden style={styles.text}>
          {remember ? '☑' : '☐'}
        </Text>
        <Text style={styles.text}>Remember me</Text>
      </Pressable>
      {/* end example */}
    </>
  );
}
