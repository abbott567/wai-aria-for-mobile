---
device: iPhone 16e, iOS 27.0.1, VoiceOver
date: 2026-11-22
method: Swiping to focus and using double tap to activate
---

## 1. Swipe right through everything that makes up each element

### Named by one text element

- Postcode, text field, double tap to edit

### Named by two text elements

- Amount
- Amount in pounds, text field, double tap to edit
- In pounds

### Don't: pair the label with the field

- Postcode
- Text field, double tap to edit

### Don't: put the second text inside LabeledContent

- Amount
- Text field, double tap to edit
- In pounds

> Note: does not work as expected

## 2. Double tap each field and wait for the keyboard

### Named by one text element

- Insertion point at end

### Named by two text elements

- Insertion point at end

> Note: the first time the field was opened, it announced "In amount in pounds, text field, is editing, character mode, insertion point at start, use the rotor to access misspelled words". Every time after that, it announced only "Insertion point at end". VoiceOver seems to decide what to say each time, rather than always saying the same thing

### Don't: pair the label with the field

- Insertion point at end

### Don't: put the second text inside LabeledContent

- Insertion point at end

## 3. Swipe away and come back to each field

### Named by one text element

- Postcode, text field, is editing, character mode, insertion point at start, use the rotor to access misspelled words

### Named by two text elements

- Amount in pounds, text field, is editing, character mode, insertion point at start, use the rotor to access misspelled words

### Don't: pair the label with the field

- Text field, is editing, character mode, insertion point at start, use the rotor to access misspelled words

### Don't: put the second text inside LabeledContent

- Text field, is editing, character mode, insertion point at start, use the rotor to access misspelled words

## 4. Double tap each label that can be focused on its own, and wait three seconds

### Named by one text element

*Not applicable*

> Note: The label is part of the same element as the field, and cannot be focused on its own

### Named by two text elements

- Amount
- In pounds

### Don't: pair the label with the field

- Postcode

### Don't: put the second text inside LabeledContent

- Amount
- In pounds
