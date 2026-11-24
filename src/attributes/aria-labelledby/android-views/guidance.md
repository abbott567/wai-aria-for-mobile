---
rating: Exact
---
There is a dedicated API, and the same behaviour can be achieved as with `aria-labelledby` on the web. For one label, use `labelFor`, which works on every version of Android. For more than one, use `addLabeledBy`, which needs Android 16 or later. On older phones, only one label can be linked.

On the label, set `labelFor` to the id of the field. TalkBack then names the field from the label.

## Named by one text element

TalkBack announces "Postcode" for the label, then "Edit box for Postcode, double tap to edit text" for the field, followed by its usual hints.

{{ do }}

## Named by two text elements

Android 16 added a way for a field to have more than one label: add each text to the field's list of labels with `addLabeledBy`. It works only on phones running Android 16 or later, and the app has to be built against Android 16.

TalkBack announces "Amount" for the first text, then "Edit box for Amount in pounds, double tap to edit text" for the field, followed by its usual hints, then "In pounds".

{{ do }}

## Don't: point both texts at the field with labelFor

Do not point more than one text element at the field with `labelFor`. Android links the field to one of them only. When tested in November 2026, TalkBack announced "Edit box for Amount" only. It did not announce "in pounds" as part of the field's name.

{{ dont }}

## Docs

- [Android Views: View.setLabelFor](https://developer.android.com/reference/android/view/View#setLabelFor(int))
- [Android Views: AccessibilityNodeInfo.addLabeledBy](https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#addLabeledBy(android.view.View))
