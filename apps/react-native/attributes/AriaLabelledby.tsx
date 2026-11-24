// The aria-labelledby screen. Each example sits between its markers, which carry its caption.

import React, {useState} from 'react';
import {Text, TextInput} from 'react-native';
import {Caption, Row, styles} from '../parts';

export function AriaLabelledby() {
  const [postcode, setPostcode] = useState('');
  const [amount, setAmount] = useState('');
  return (
    <>
      <Caption name="Named by one text element" />
      <Row>
        {/* example: Named by one text element */}
        <Text nativeID="postcode-label" style={styles.text}>
          Postcode
        </Text>
        <TextInput
          aria-labelledby="postcode-label"
          accessibilityLabel="Postcode"
          value={postcode}
          onChangeText={setPostcode}
          style={styles.input}
        />
        {/* end example */}
      </Row>
      <Caption name="Named by two text elements" />
      {/* aria-labelledby takes one id, so the list goes in accessibilityLabelledBy. */}
      <Row>
        {/* example: Named by two text elements */}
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
        {/* end example */}
      </Row>
    </>
  );
}
