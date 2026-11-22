// The 44 entries. One component per entry, each with its own state, implementing what the entry's page
// recommends for React Native. The comment on each is the option's name on that page.

import React, {useState} from 'react';
import {AccessibilityInfo, Modal, Platform, Pressable, Text, TextInput, View} from 'react-native';
import {Btn, Row, styles, tap, Variant} from './parts';

export type Entry = {number: number; name: string; kind: 'state' | 'role'; screen: React.ComponentType};

function entry(number: number, name: string, screen: React.ComponentType): Entry {
  return {number, name, kind: number <= 21 ? 'state' : 'role', screen};
}

// iOS has no live regions, so the page asks for an announcement there. Android gets the region.
const announceOnIOS = (text: string) => {
  if (Platform.OS === 'ios') {
    AccessibilityInfo.announceForAccessibility(text);
  }
};

// ---- States and properties ----------------------------------------------------------------------

// Set the label
function AriaLabel() {
  return (
    <Pressable role="button" aria-label="Search" {...tap(() => {})} style={styles.button}>
      <Text style={styles.buttonText}>🔍</Text>
    </Pressable>
  );
}

// Label by id on Android, label text on iOS
function AriaLabelledby() {
  const [postcode, setPostcode] = useState('');
  return (
    <Row>
      <Text nativeID="postcode-label" style={styles.text}>
        Postcode
      </Text>
      <TextInput aria-labelledby="postcode-label" accessibilityLabel="Postcode" value={postcode} onChangeText={setPostcode} style={styles.input} />
    </Row>
  );
}

// Set the hint
function AriaDescribedby() {
  return <Btn label="Open report" accessibilityHint="Opens in a new window" />;
}

// Hide it
function AriaHidden() {
  return (
    <Row>
      <Text aria-hidden style={styles.text}>
        ★
      </Text>
      <Text style={styles.text}>Featured item</Text>
    </Row>
  );
}

// Set the expanded state
function AriaExpanded() {
  const [open, setOpen] = useState(false);
  return (
    <>
      <Btn label="Show details" aria-expanded={open} onPress={() => setOpen(!open)} />
      {open && <Text style={styles.text}>Delivery takes 3 to 5 days.</Text>}
    </>
  );
}

// Set the checked state
function AriaChecked() {
  const [agreed, setAgreed] = useState(true);
  return (
    <>
      <Pressable role="checkbox" aria-checked={agreed} {...tap(() => setAgreed(!agreed))} style={styles.row}>
        <Text aria-hidden style={styles.text}>
          {agreed ? '☑' : '☐'}
        </Text>
        <Text style={styles.text}>Agree to terms</Text>
      </Pressable>
      {/* The label is given outright here. For "mixed", Android builds the description from the label prop and the
          word "mixed"; with no label prop TalkBack read only "mixed, tick box" (React Native 0.88). */}
      <Pressable role="checkbox" aria-checked="mixed" aria-label="Select all" {...tap(() => {})} style={styles.row}>
        <Text aria-hidden style={styles.text}>
          ▭
        </Text>
        <Text style={styles.text}>Select all</Text>
      </Pressable>
    </>
  );
}

// Set the selected state
function AriaSelected() {
  const [folder, setFolder] = useState(0);
  return (
    <Row>
      {['Inbox', 'Sent'].map((name, i) => (
        <Pressable key={name} role="tab" aria-selected={folder === i} {...tap(() => setFolder(i))} style={[styles.button, folder === i && styles.selected]}>
          <Text style={styles.buttonText}>{name}</Text>
        </Pressable>
      ))}
    </Row>
  );
}

// Toggle button role with a checked state
function AriaPressed() {
  const [bold, setBold] = useState(true);
  return (
    <Pressable accessibilityRole="togglebutton" accessibilityState={{checked: bold}} {...tap(() => setBold(!bold))} style={[styles.button, bold && styles.selected]}>
      <Text style={styles.buttonText}>Bold</Text>
    </Pressable>
  );
}

// Set the disabled state
function AriaDisabled() {
  return <Btn label="Submit" aria-disabled />;
}

// Mark it selected
function AriaCurrent() {
  return (
    <Row>
      {['Home', 'Orders', 'Account'].map((name, i) => (
        <Text key={name} role="link" accessibilityState={{selected: i === 0}} style={[styles.buttonText, i === 0 && styles.selected]}>
          {name}
        </Text>
      ))}
    </Row>
  );
}

// Visible text plus the busy state
function AriaBusy() {
  const [results, setResults] = useState('Not started');
  const load = () => {
    setResults('Loading results');
    setTimeout(() => setResults('3 results loaded'), 2000);
  };
  return (
    <>
      <Btn label="Load results" onPress={load} />
      <Text accessibilityState={{busy: results === 'Loading results'}} style={styles.text}>
        {results}
      </Text>
    </>
  );
}

// Put the error in the label and announce it
function AriaInvalid() {
  const [email, setEmail] = useState('craig@');
  const [invalid, setInvalid] = useState(false);
  const message = 'Enter an email address in the correct format';
  const validate = () => {
    const bad = !email.includes('@') || email.endsWith('@');
    setInvalid(bad);
    if (bad) {
      AccessibilityInfo.announceForAccessibility(message);
    }
  };
  return (
    <>
      <TextInput accessibilityLabel={invalid ? `Email, invalid, ${message}` : 'Email'} value={email} onChangeText={setEmail} style={styles.input} />
      {invalid && <Text style={styles.error}>{message}</Text>}
      <Btn label="Validate" onPress={validate} />
    </>
  );
}

// Live region on Android, announcement on iOS
function AriaLive() {
  const [basket, setBasket] = useState(0);
  const add = () => {
    setBasket(basket + 1);
    announceOnIOS(`${basket + 1} items in basket`);
  };
  return (
    <>
      <Btn label="Add item" onPress={add} />
      <Text accessibilityLiveRegion="polite" style={styles.text}>
        {basket} items in basket
      </Text>
    </>
  );
}

// Use Modal
function AriaModal() {
  const [shown, setShown] = useState(false);
  return (
    <>
      <Btn label="Delete item" onPress={() => setShown(true)} />
      <Modal visible={shown} transparent animationType="fade" onRequestClose={() => setShown(false)}>
        <View style={styles.sheet}>
          <View style={styles.card} accessibilityViewIsModal>
            <Text role="heading" style={styles.heading}>
              Delete this item?
            </Text>
            <Text style={styles.text}>This cannot be undone.</Text>
            <Row>
              <Btn label="Cancel" onPress={() => setShown(false)} />
              <Btn label="Delete" onPress={() => setShown(false)} />
            </Row>
          </View>
        </View>
      </Modal>
    </>
  );
}

// Adjustable with a value
function AriaValuenow() {
  const [volume, setVolume] = useState(40);
  return (
    <View
      accessible
      accessibilityRole="adjustable"
      accessibilityLabel="Volume"
      accessibilityValue={{min: 0, max: 100, now: volume, text: `${volume} percent`}}
      accessibilityActions={[{name: 'increment'}, {name: 'decrement'}]}
      onAccessibilityAction={e => setVolume(v => Math.max(0, Math.min(100, v + (e.nativeEvent.actionName === 'increment' ? 10 : -10))))}
      style={styles.track}>
      <View style={[styles.fill40, {width: `${volume}%`}]} />
    </View>
  );
}

// Say it in the hint
function AriaHaspopup() {
  const [open, setOpen] = useState(false);
  return (
    <>
      <Btn label="Options" accessibilityHint="Opens a menu" onPress={() => setOpen(!open)} />
      {open && (
        <Row>
          <Btn label="Rename" onPress={() => setOpen(false)} />
          <Btn label="Delete" onPress={() => setOpen(false)} />
        </Row>
      )}
    </>
  );
}

// Heading role
function AriaLevel() {
  return (
    <Text role="heading" style={styles.heading}>
      Delivery
    </Text>
  );
}

// Put the position in the label
function AriaPosinset() {
  return (
    <>
      {['Apples', 'Pears', 'Plums'].map((item, i) => (
        <Text key={item} accessibilityLabel={`${item}, ${i + 1} of 3`} style={styles.text}>
          {item}
        </Text>
      ))}
    </>
  );
}

// Put required in the label
function AriaRequired() {
  const [name, setName] = useState('');
  return (
    <>
      <Text aria-hidden style={styles.text}>
        Name (required)
      </Text>
      <TextInput accessibilityLabel="Name (required)" value={name} onChangeText={setName} style={styles.input} />
    </>
  );
}

// Put the word in the label
function AriaRoledescription() {
  return (
    <Text accessibilityLabel="Welcome to the tour, slide" style={styles.text}>
      Welcome to the tour
    </Text>
  );
}

// Order the elements
function AriaControls() {
  const [shown, setShown] = useState(false);
  return (
    <>
      <Btn label="Toggle filters" onPress={() => setShown(!shown)} />
      {shown && <Text style={styles.text}>Filter panel content</Text>}
    </>
  );
}

// ---- Roles --------------------------------------------------------------------------------------

// Button role
function ButtonRole() {
  return <Btn label="Save" />;
}

// Link role
function LinkRole() {
  return (
    <Text role="link" {...tap(() => {})} style={styles.buttonText}>
      Delivery policy
    </Text>
  );
}

// Checkbox role with a checked state
function CheckboxRole() {
  const [updates, setUpdates] = useState(true);
  return (
    <Pressable role="checkbox" accessibilityState={{checked: updates}} {...tap(() => setUpdates(!updates))} style={styles.row}>
      <Text aria-hidden style={styles.text}>
        {updates ? '☑' : '☐'}
      </Text>
      <Text style={styles.text}>Send me updates</Text>
    </Pressable>
  );
}

// Radio and radiogroup roles
function RadioRole() {
  const [speed, setSpeed] = useState('Standard');
  return (
    <View role="radiogroup" aria-label="Delivery speed" style={styles.row}>
      {['Standard', 'Express'].map(name => (
        <Pressable key={name} role="radio" accessibilityState={{checked: speed === name}} {...tap(() => setSpeed(name))} style={styles.row}>
          <Text aria-hidden style={styles.text}>
            {speed === name ? '◉' : '○'}
          </Text>
          <Text style={styles.text}>{name}</Text>
        </Pressable>
      ))}
    </View>
  );
}

// Switch role with a checked state
function SwitchRole() {
  const [on, setOn] = useState(true);
  return (
    <Pressable role="switch" accessibilityState={{checked: on}} {...tap(() => setOn(!on))} style={[styles.button, on && styles.selected]}>
      <Text style={styles.buttonText}>Notifications</Text>
    </Pressable>
  );
}

// Use TextInput
function TextboxRole() {
  const [town, setTown] = useState('');
  const [query, setQuery] = useState('');
  return (
    <>
      <Variant name="Text field" />
      <Text aria-hidden style={styles.text}>
        Town
      </Text>
      <TextInput accessibilityLabel="Town" value={town} onChangeText={setTown} style={styles.input} />
      <Variant name="Search field" />
      <Text aria-hidden style={styles.text}>
        Search
      </Text>
      <TextInput accessibilityRole="search" accessibilityLabel="Search" value={query} onChangeText={setQuery} style={styles.input} />
    </>
  );
}

// Combobox role
function ComboboxRole() {
  const countries = ['United Kingdom', 'Ireland', 'France'];
  const [country, setCountry] = useState(countries[0]);
  const [open, setOpen] = useState(false);
  return (
    <>
      <Pressable role="combobox" aria-label={`Country: ${country}`} {...tap(() => setOpen(!open))} style={styles.button}>
        <Text style={styles.buttonText}>Country: {country}</Text>
      </Pressable>
      {open &&
        countries.map(name => (
          <Pressable key={name} role="option" aria-selected={country === name} {...tap(() => (setCountry(name), setOpen(false)))} style={[styles.button, country === name && styles.selected]}>
            <Text style={styles.buttonText}>{name}</Text>
          </Pressable>
        ))}
    </>
  );
}

// Adjustable role with a value
function SliderRole() {
  const [brightness, setBrightness] = useState(60);
  return (
    <View
      accessible
      accessibilityRole="adjustable"
      accessibilityLabel="Brightness"
      accessibilityValue={{min: 0, max: 100, now: brightness}}
      accessibilityActions={[{name: 'increment'}, {name: 'decrement'}]}
      onAccessibilityAction={e => setBrightness(v => Math.max(0, Math.min(100, v + (e.nativeEvent.actionName === 'increment' ? 10 : -10))))}
      style={styles.track}>
      <View style={[styles.fill40, {width: `${brightness}%`}]} />
    </View>
  );
}

// Adjustable role
function SpinbuttonRole() {
  const [quantity, setQuantity] = useState(2);
  return (
    <View
      accessible
      accessibilityRole="adjustable"
      accessibilityLabel="Quantity"
      accessibilityValue={{text: `${quantity}`}}
      accessibilityActions={[{name: 'increment'}, {name: 'decrement'}]}
      onAccessibilityAction={e => setQuantity(v => Math.max(1, Math.min(10, v + (e.nativeEvent.actionName === 'increment' ? 1 : -1))))}>
      <Text style={styles.text}>Quantity: {quantity}</Text>
    </View>
  );
}

// Progressbar role with a value
function ProgressbarRole() {
  return (
    <View accessible accessibilityRole="progressbar" accessibilityLabel="Upload" accessibilityValue={{min: 0, max: 100, now: 70}} style={styles.track}>
      <View style={[styles.fill40, {width: '70%'}]} />
    </View>
  );
}

// Heading role
function HeadingRole() {
  return (
    <Text role="heading" style={styles.heading}>
      Your basket
    </Text>
  );
}

// Image role with a label
function ImgRole() {
  return (
    <>
      <View accessible role="img" accessibilityLabel="A red bicycle leaning on a wall" style={styles.picture} />
      <Row>
        <View style={styles.dot} />
        <Text style={styles.text}>Decorative dot before this text</Text>
      </Row>
    </>
  );
}

// List roles
function ListRole() {
  return (
    <View role="list">
      {['Apples', 'Pears', 'Plums'].map(item => (
        <Text key={item} role="listitem" style={styles.text}>
          {item}
        </Text>
      ))}
    </View>
  );
}

// Grid role
function TableRole() {
  const rows = [
    ['Apples', '£1.20'],
    ['Pears', '£1.50'],
  ];
  return (
    <View role="grid" aria-label="Prices">
      <Row>
        <Text style={[styles.text, {width: 120, fontWeight: '600'}]}>Item</Text>
        <Text style={[styles.text, {width: 120, fontWeight: '600'}]}>Price</Text>
      </Row>
      {rows.map(([item, price]) => (
        <Row key={item}>
          <Text style={[styles.text, {width: 120}]}>{item}</Text>
          <Text accessibilityLabel={`Price, ${price}`} style={[styles.text, {width: 120}]}>
            {price}
          </Text>
        </Row>
      ))}
    </View>
  );
}

// Tab bar on the container, tab on the items
function TablistRole() {
  const [tab, setTab] = useState(0);
  return (
    <>
      <View accessibilityRole="tabbar" aria-label="Order" style={styles.row}>
        {['Summary', 'Items'].map((name, i) => (
          <Pressable key={name} role="tab" accessibilityState={{selected: tab === i}} {...tap(() => setTab(i))} style={[styles.button, tab === i && styles.selected]}>
            <Text style={styles.buttonText}>{name}</Text>
          </Pressable>
        ))}
      </View>
      <Text style={styles.text}>{tab === 0 ? 'Two items, £2.70' : 'Apples, Pears'}</Text>
    </>
  );
}

// Menu roles
function MenuRole() {
  const [open, setOpen] = useState(false);
  return (
    <>
      <Btn label="Edit" onPress={() => setOpen(!open)} />
      {open && (
        <View role="menu" aria-label="Edit" style={styles.row}>
          {['Cut', 'Copy', 'Paste'].map(name => (
            <Pressable key={name} role="menuitem" {...tap(() => setOpen(false))} style={styles.button}>
              <Text style={styles.buttonText}>{name}</Text>
            </Pressable>
          ))}
        </View>
      )}
    </>
  );
}

// Use Modal with a heading
function DialogRole() {
  const [dialog, setDialog] = useState(false);
  const [alert, setAlert] = useState(false);
  return (
    <>
      <Btn label="Open dialog" onPress={() => setDialog(true)} />
      <Btn label="Open alert dialog" onPress={() => setAlert(true)} />
      <Modal visible={dialog} transparent animationType="fade" onRequestClose={() => setDialog(false)}>
        <View style={styles.sheet}>
          <View style={styles.card} role="dialog">
            <Text role="heading" style={styles.heading}>
              Edit name
            </Text>
            <Btn label="Done" onPress={() => setDialog(false)} />
          </View>
        </View>
      </Modal>
      <Modal visible={alert} transparent animationType="fade" onRequestClose={() => setAlert(false)}>
        <View style={styles.sheet}>
          <View style={styles.card} role="alertdialog">
            <Text role="heading" style={styles.heading}>
              Discard changes?
            </Text>
            <Row>
              <Btn label="Keep" onPress={() => setAlert(false)} />
              <Btn label="Discard" onPress={() => setAlert(false)} />
            </Row>
          </View>
        </View>
      </Modal>
    </>
  );
}

// Live region on Android, announcement on iOS
function AlertRole() {
  const [status, setStatus] = useState('');
  const [alert, setAlert] = useState('');
  return (
    <>
      <Btn label="Save draft" onPress={() => (setStatus('Saved'), announceOnIOS('Saved'))} />
      <Btn label="Break connection" onPress={() => (setAlert('Connection lost'), announceOnIOS('Connection lost'))} />
      <Text accessibilityLiveRegion="polite" style={styles.text}>
        {status}
      </Text>
      <Text accessibilityLiveRegion="assertive" style={styles.text}>
        {alert}
      </Text>
    </>
  );
}

// Put the text in the hint
function TooltipRole() {
  const [shown, setShown] = useState(false);
  return (
    <>
      <Btn label="Info" accessibilityHint="Prices include VAT" onPress={() => setShown(!shown)} />
      {shown && <Text style={styles.text}>Prices include VAT</Text>}
    </>
  );
}

// Merge with a label
function GroupRole() {
  return (
    <View accessible accessibilityLabel="Two items, £2.70" style={styles.row}>
      <Text style={styles.text}>Two items,</Text>
      <Text style={styles.text}>£2.70</Text>
    </View>
  );
}

// Use headings instead
function LandmarksRole() {
  return (
    <Text role="heading" style={styles.heading}>
      Landmarks have no equivalent; use headings.
    </Text>
  );
}

// Nothing to ask for
function SeparatorRole() {
  return (
    <>
      <Text style={styles.text}>Before the rule</Text>
      <View role="separator" style={styles.rule} />
      <Text style={styles.text}>After the rule</Text>
    </>
  );
}

// None role
function PresentationRole() {
  return (
    <>
      <Text role="none" accessible={false} style={styles.text}>
        ▢
      </Text>
      <Text style={styles.text}>Text after a presentational image</Text>
    </>
  );
}

export const entries: Entry[] = [
  entry(1, 'aria-label', AriaLabel),
  entry(2, 'aria-labelledby', AriaLabelledby),
  entry(3, 'aria-describedby', AriaDescribedby),
  entry(4, 'aria-hidden', AriaHidden),
  entry(5, 'aria-expanded', AriaExpanded),
  entry(6, 'aria-checked', AriaChecked),
  entry(7, 'aria-selected', AriaSelected),
  entry(8, 'aria-pressed', AriaPressed),
  entry(9, 'aria-disabled', AriaDisabled),
  entry(10, 'aria-current', AriaCurrent),
  entry(11, 'aria-busy', AriaBusy),
  entry(12, 'aria-invalid', AriaInvalid),
  entry(13, 'aria-live', AriaLive),
  entry(14, 'aria-modal', AriaModal),
  entry(15, 'aria-valuenow', AriaValuenow),
  entry(16, 'aria-haspopup', AriaHaspopup),
  entry(17, 'aria-level', AriaLevel),
  entry(18, 'aria-posinset', AriaPosinset),
  entry(19, 'aria-required', AriaRequired),
  entry(20, 'aria-roledescription', AriaRoledescription),
  entry(21, 'aria-controls', AriaControls),
  entry(22, 'button', ButtonRole),
  entry(23, 'link', LinkRole),
  entry(24, 'checkbox', CheckboxRole),
  entry(25, 'radio', RadioRole),
  entry(26, 'switch', SwitchRole),
  entry(27, 'textbox', TextboxRole),
  entry(28, 'combobox', ComboboxRole),
  entry(29, 'slider', SliderRole),
  entry(30, 'spinbutton', SpinbuttonRole),
  entry(31, 'progressbar', ProgressbarRole),
  entry(32, 'heading', HeadingRole),
  entry(33, 'img', ImgRole),
  entry(34, 'list', ListRole),
  entry(35, 'table', TableRole),
  entry(36, 'tablist', TablistRole),
  entry(37, 'menu', MenuRole),
  entry(38, 'dialog', DialogRole),
  entry(39, 'alert', AlertRole),
  entry(40, 'tooltip', TooltipRole),
  entry(41, 'group', GroupRole),
  entry(42, 'landmarks', LandmarksRole),
  entry(43, 'separator', SeparatorRole),
  entry(44, 'presentation', PresentationRole),
];
