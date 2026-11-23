// The attributes the guide covers so far. One component for each, with its own state, in React Native.
// The comment on each is the option's name on the attribute's page.

import React, {useState} from 'react';
import {Image, Platform, Pressable, Text, TextInput, View} from 'react-native';
import {Btn, Row, styles, tap, Variant} from './parts';

const star = require('./star.png');

export type Entry = {number: number; name: string; screen: React.ComponentType};

// Set the label
function AriaLabel() {
  return (
    <>
      <Variant name="An icon with no text" />
      {/* The magnifying glass is drawn with two plain views, so the button has no text of its own. */}
      <Pressable role="button" aria-label="Search" {...tap(() => {})} style={styles.button}>
        <View style={styles.icon}>
          <View style={styles.lens} />
          <View style={styles.handle} />
        </View>
      </Pressable>
      <Variant name="Visible text replaced" />
      <Pressable role="button" aria-label="Close" {...tap(() => {})} style={styles.button}>
        <Text style={styles.buttonText}>X</Text>
      </Pressable>
    </>
  );
}

// Label by id on Android, label text on iOS
function AriaLabelledby() {
  const [postcode, setPostcode] = useState('');
  const [amount, setAmount] = useState('');
  return (
    <>
      <Variant name="Named by one text element" />
      <Row>
        <Text nativeID="postcode-label" style={styles.text}>
          Postcode
        </Text>
        <TextInput aria-labelledby="postcode-label" accessibilityLabel="Postcode" value={postcode} onChangeText={setPostcode} style={styles.input} />
      </Row>
      <Variant name="Named by two text elements" />
      {/* aria-labelledby takes one id, so the list goes in accessibilityLabelledBy. */}
      <Row>
        <Text nativeID="amount-label" style={styles.text}>
          Amount
        </Text>
        <TextInput
          accessibilityLabelledBy={['amount-label', 'amount-unit']}
          accessibilityLabel="Amount in pounds"
          value={amount}
          onChangeText={setAmount}
          style={[styles.input, styles.inputShort]}
        />
        <Text nativeID="amount-unit" style={styles.text}>
          in pounds
        </Text>
      </Row>
    </>
  );
}

// Hide it
function AriaHidden() {
  // Every star has alt text, so it would be read if nothing hid it. React Native has no icons of its own, so the
  // star is a small image that ships with the app.
  const featured = <Text style={styles.text}>Featured item</Text>;
  return (
    <>
      <Variant name="Hidden image" />
      <Row>
        <Image source={star} alt="Star" aria-hidden style={styles.star} />
        {featured}
      </Row>
      <Variant name="Hidden text" />
      <Row>
        <Text aria-hidden style={styles.text}>
          New
        </Text>
        {featured}
      </Row>
      <Variant name="Hidden with everything inside it" />
      <Row>
        <View aria-hidden style={styles.row}>
          <Image source={star} alt="Star" style={styles.star} />
          <Text style={styles.text}>New</Text>
        </View>
        {featured}
      </Row>
      <Variant name="Set to not hidden" />
      <Row>
        <Image source={star} alt="Star" aria-hidden={false} style={styles.star} />
        {featured}
      </Row>
      <Variant name="Not set" />
      <Row>
        <Image source={star} alt="Star" style={styles.star} />
        {featured}
      </Row>
      {/* An image with no name and nothing set, like an image with no alt text on the web. */}
      <Variant name="Not set, with no name" />
      <Row>
        <Image source={star} style={styles.star} />
        {featured}
      </Row>
      {/* A mistake, shown on purpose so that it can be heard: ARIA in HTML says not to hide focusable elements. */}
      <Variant name="Don't: hide a control" />
      <Row>
        <Btn label="Save" aria-hidden />
        {featured}
      </Row>
    </>
  );
}

// Set the checked state
function AriaChecked() {
  const [agreed, setAgreed] = useState(true);
  const [selectAll, setSelectAll] = useState<boolean | 'mixed'>('mixed');
  const [remember, setRemember] = useState(true);
  const box = (on: boolean | 'mixed') => (on === 'mixed' ? '▭' : on ? '☑' : '☐');
  return (
    <>
      <Variant name="Checked or unchecked" />
      <Pressable role="checkbox" aria-checked={agreed} {...tap(() => setAgreed(!agreed))} style={styles.row}>
        <Text aria-hidden style={styles.text}>
          {box(agreed)}
        </Text>
        <Text style={styles.text}>Agree to terms</Text>
      </Pressable>
      {/* Indeterminate to start with. A press checks it, and after that it checks and unchecks. The label is given
          outright: for "mixed", Android builds the description from the label prop and the word "mixed"; with no
          label prop TalkBack read only "mixed, tick box" (React Native 0.88). */}
      <Variant name="Indeterminate" />
      <Pressable
        role="checkbox"
        aria-checked={selectAll}
        aria-label="Select all"
        {...tap(() => setSelectAll(selectAll !== true))}
        style={styles.row}>
        <Text aria-hidden style={styles.text}>
          {box(selectAll)}
        </Text>
        <Text style={styles.text}>Select all</Text>
      </Pressable>
      <Variant name="Not set" />
      <Btn label="Read the terms" />
      {/* A mistake, shown on purpose so that it can be heard: the checkmark is drawn, but no role or state is given. */}
      <Variant name="Don't: leave the state off" />
      <Pressable {...tap(() => setRemember(!remember))} style={styles.row}>
        <Text aria-hidden style={styles.text}>
          {box(remember)}
        </Text>
        <Text style={styles.text}>Remember me</Text>
      </Pressable>
    </>
  );
}

// Set the expanded state
function AriaExpanded() {
  const [delivery, setDelivery] = useState(false);
  const [returns, setReturns] = useState(false);
  return (
    <>
      {/* On iOS, aria-expanded gave VoiceOver "expanded" but nothing at all when collapsed (React Native 0.88, heard by
          hand on 23 November 2026). So on iOS the state is written into the label instead. Both together would say
          "expanded" twice there. Android is given aria-expanded. */}
      <Variant name="Collapsed or expanded" />
      <Pressable
        role="button"
        aria-expanded={Platform.OS === 'android' ? delivery : undefined}
        aria-label={Platform.OS === 'ios' ? `Delivery options, ${delivery ? 'expanded' : 'collapsed'}` : undefined}
        {...tap(() => setDelivery(!delivery))}
        style={[styles.button, styles.row]}>
        <Arrow open={delivery} />
        <Text style={styles.buttonText}>Delivery options</Text>
      </Pressable>
      {delivery && <Text style={styles.text}>Standard delivery takes 3 to 5 working days.</Text>}
      <Variant name="Not set" />
      <Btn label="Contact us" />
      {/* A mistake, shown on purpose so that it can be heard: the arrow turns and the text shows, but no state is given. */}
      <Variant name="Don't: leave the state off" />
      <Pressable role="button" {...tap(() => setReturns(!returns))} style={[styles.button, styles.row]}>
        <Arrow open={returns} />
        <Text style={styles.buttonText}>Returns policy</Text>
      </Pressable>
      {returns && <Text style={styles.text}>You can return an item within 30 days.</Text>}
    </>
  );
}

/** An arrow drawn with two borders, pointing right when collapsed and down when expanded. It has no text, so it is not read. */
function Arrow({open}: {open: boolean}) {
  return <View style={[styles.arrow, {transform: [{rotate: open ? '45deg' : '-45deg'}]}]} />;
}

export const entries: Entry[] = [
  {number: 1, name: 'aria-label', screen: AriaLabel},
  {number: 2, name: 'aria-labelledby', screen: AriaLabelledby},
  {number: 4, name: 'aria-hidden', screen: AriaHidden},
  {number: 6, name: 'aria-checked', screen: AriaChecked},
  {number: 7, name: 'aria-expanded', screen: AriaExpanded},
];
