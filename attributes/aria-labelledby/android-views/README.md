# `aria-labelledby` in Android Views

**On the web:** Names an element from the text of one or more other elements, such as a visible label beside a field.

This page is the Android Views part of the [`aria-labelledby` guide](../README.md), which has the values the attribute can take and the examples every test app shows. Every "Do" example below is the code in the Android Views test app. What a screen reader announces is quoted from the [test results](#test-results).

**Exact**: There is a dedicated API, and the same behaviour can be achieved as with `aria-labelledby` on the web. For one label, use `labelFor`, which works on every version of Android. For more than one, use `addLabeledBy`, which needs Android 16 or later. On older phones, only one label can be linked.

On the label, set `labelFor` to the id of the field. TalkBack then names the field from the label.

## Named by one text element

TalkBack announces "Postcode" for the label, then "Edit box for Postcode, double tap to edit text" for the field, followed by its usual hints.

Do:
```kotlin
val field = EditText(context).apply { id = View.generateViewId() }

val label = TextView(context).apply {
    text = "Postcode"
    labelFor = field.id
}
```

## Named by two text elements

Android 16 added a way for a field to have more than one label: add each text to the field's list of labels with `addLabeledBy`. It works only on phones running Android 16 or later, and the app has to be built against Android 16.

TalkBack announces "Amount" for the first text, then "Edit box for Amount in pounds, double tap to edit text" for the field, followed by its usual hints, then "In pounds".

Do:
```kotlin
val before = TextView(context).apply { text = "Amount" }
val after = TextView(context).apply { text = "in pounds" }

val amount = EditText(context).apply {
    accessibilityDelegate = object : View.AccessibilityDelegate() {
        override fun onInitializeAccessibilityNodeInfo(host: View, info: AccessibilityNodeInfo) {
            super.onInitializeAccessibilityNodeInfo(host, info)
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.BAKLAVA) {
                info.addLabeledBy(before)
                info.addLabeledBy(after)
            }
        }
    }
}
```

Do not point more than one text element at the field with `labelFor`. Android links the field to one of them only. When tested in November 2026, TalkBack announced "Edit box for Amount" only, it did not announce "in pounds" as part of the field's name.

Don't:
```kotlin
val amount = EditText(context).apply { id = View.generateViewId() }

val before = TextView(context).apply {
    text = "Amount"
    labelFor = amount.id
}
val after = TextView(context).apply {
    text = "in pounds"
    labelFor = amount.id
}
```

## Docs

- [Android Views: View.setLabelFor](https://developer.android.com/reference/android/view/View#setLabelFor(int))
- [Android Views: AccessibilityNodeInfo.addLabeledBy](https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#addLabeledBy(android.view.View))

## Test results

Every result below is a real test, by a real person, using a real screen reader. The tests are in [tests.md](../tests.md). The tests cover screen readers only. Voice control has not been tested.

| Platform | Results | Date |
| --- | --- | --- |
| Android, Android Views, TalkBack | [results/android-views.md](results/android-views.md) | 23 Nov 2026 |

Back to [`aria-labelledby`](../README.md).
