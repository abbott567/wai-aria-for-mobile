// The aria-expanded screen. Each example sits between its markers, which carry its caption. An example with state has
// two marked parts: its state here at the top, and its control further down. The arrow on a button is drawn with two
// borders, pointing right when collapsed and down when expanded. It has no text, so it is not read.

import React, {useState} from 'react';
import {Platform, Pressable, Text, View} from 'react-native';
import {Caption, styles} from '../parts';

export function AriaExpanded() {
  // example: Collapsed or expanded
  const [delivery, setDelivery] = useState(false);
  // end example

  // example: Don't: leave the state off
  const [returns, setReturns] = useState(false);
  // end example

  return (
    <>
      {/* On iOS, aria-expanded gave VoiceOver "expanded" but nothing at all when collapsed (React Native 0.88, heard by
          hand on 23 November 2026). So on iOS the state is written into the label instead. Both together would say
          "expanded" twice there. Android is given aria-expanded. */}
      <Caption name="Collapsed or expanded" />

      {/* example: Collapsed or expanded */}
      <Pressable
        role="button"
        aria-expanded={Platform.OS === 'android' ? delivery : undefined}
        aria-label={Platform.OS === 'ios' ? `Delivery options, ${delivery ? 'expanded' : 'collapsed'}` : undefined}
        onPress={() => setDelivery(!delivery)}
        style={[styles.button, styles.row]}>
        <View style={[styles.arrow, {transform: [{rotate: delivery ? '45deg' : '-45deg'}]}]} />
        <Text style={styles.buttonText}>Delivery options</Text>
      </Pressable>
      {delivery && <Text style={styles.text}>Standard delivery takes 3 to 5 working days.</Text>}
      {/* end example */}

      <Caption name="Not set" />

      {/* example: Not set */}
      <Pressable role="button" onPress={() => {}} style={styles.button}>
        <Text style={styles.buttonText}>Contact us</Text>
      </Pressable>
      {/* end example */}

      {/* A mistake, shown on purpose so that it can be heard: the arrow turns and the text shows, but no state is given. */}
      <Caption name="Don't: leave the state off" />

      {/* example: Don't: leave the state off */}
      <Pressable role="button" onPress={() => setReturns(!returns)} style={[styles.button, styles.row]}>
        <View style={[styles.arrow, {transform: [{rotate: returns ? '45deg' : '-45deg'}]}]} />
        <Text style={styles.buttonText}>Returns policy</Text>
      </Pressable>
      {returns && <Text style={styles.text}>You can return an item within 30 days.</Text>}
      {/* end example */}
    </>
  );
}
