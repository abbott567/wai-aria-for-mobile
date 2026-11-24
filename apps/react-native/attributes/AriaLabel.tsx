// The aria-label screen. Each example sits between its markers, which carry its caption.

import React from 'react';
import {Pressable, Text, View} from 'react-native';
import {Caption, styles} from '../parts';

export function AriaLabel() {
  return (
    <>
      <Caption name="An icon with no text" />

      {/* example: An icon with no text */}
      <Pressable role="button" aria-label="Search" onPress={() => {}} style={styles.button}>
        {/* The magnifying glass is drawn with two plain views, so the button has no text of its own. */}
        <View style={styles.icon}>
          <View style={styles.lens} />
          <View style={styles.handle} />
        </View>
      </Pressable>
      {/* end example */}

      <Caption name="Visible text replaced" />

      {/* example: Visible text replaced */}
      <Pressable role="button" aria-label="Close" onPress={() => {}} style={styles.button}>
        <Text style={styles.buttonText}>X</Text>
      </Pressable>
      {/* end example */}
    </>
  );
}
