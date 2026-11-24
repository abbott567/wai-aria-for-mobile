// The aria-hidden screen. Each example sits between its markers, which carry its caption, and beside the text
// "Featured item". Every star but one has alt text, so it would be read if nothing hid it. React Native has no icons
// of its own, so the star is a small image that ships with the app.

import React from 'react';
import {Image, Pressable, Text, View} from 'react-native';
import {Caption, Row, styles} from '../parts';

const star = require('../star.png');

export function AriaHidden() {
  const featured = <Text style={styles.text}>Featured item</Text>;
  return (
    <>
      <Caption name="Hidden image" />
      <Row>
        {/* example: Hidden image */}
        <Image source={star} alt="Star" aria-hidden style={styles.star} />
        {/* end example */}

        {featured}
      </Row>
      <Caption name="Hidden text" />
      <Row>
        {/* example: Hidden text */}
        <Text aria-hidden style={styles.text}>
          New
        </Text>
        {/* end example */}

        {featured}
      </Row>
      <Caption name="Hidden with everything inside it" />
      <Row>
        {/* example: Hidden with everything inside it */}
        <View aria-hidden style={styles.row}>
          <Image source={star} alt="Star" style={styles.star} />
          <Text style={styles.text}>New</Text>
        </View>
        {/* end example */}

        {featured}
      </Row>
      <Caption name="Set to not hidden" />
      <Row>
        {/* example: Set to not hidden */}
        <Image source={star} alt="Star" aria-hidden={false} style={styles.star} />
        {/* end example */}

        {featured}
      </Row>
      <Caption name="Not set" />
      <Row>
        {/* example: Not set */}
        <Image source={star} alt="Star" style={styles.star} />
        {/* end example */}

        {featured}
      </Row>
      {/* An image with no name and nothing set, like an image with no alt text on the web. */}
      <Caption name="Not set, with no name" />
      <Row>
        {/* example: Not set, with no name */}
        <Image source={star} style={styles.star} />
        {/* end example */}

        {featured}
      </Row>
      {/* A mistake, shown on purpose so that it can be heard: ARIA in HTML says not to hide focusable elements. */}
      <Caption name="Don't: hide a control" />
      <Row>
        {/* example: Don't: hide a control */}
        <Pressable role="button" aria-hidden onPress={() => {}} style={styles.button}>
          <Text style={styles.buttonText}>Save</Text>
        </Pressable>
        {/* end example */}

        {featured}
      </Row>
    </>
  );
}
