# `aria-label` in Android Views

**On the web:** Gives an element an accessible name that replaces its content. The name is announced by screen readers and used for "say what you see" features when using voice recognition.

This page is the Android Views part of the [`aria-label` guide](../README.md), which has the values the attribute can take and the examples every test app shows. Every "Do" example below is the code in the Android Views test app. What a screen reader announces is quoted from the [test results](#test-results).

**Exact**: There is a dedicated API, and the same behaviour can be achieved as with `aria-label` on the web.

Set `contentDescription` on the element. TalkBack will announce the assigned label along with the element's role.

## An icon with no text

TalkBack announces "Search, button, double tap to activate".

Do:
```kotlin
ImageButton(context).apply {
    setImageResource(android.R.drawable.ic_menu_search)
    contentDescription = "Search"
}
```

## Visible text replaced

TalkBack announces "Close, button, double tap to activate". The "X" is not read.

Do:
```kotlin
Button(context).apply {
    text = "X"
    contentDescription = "Close"
}
```

## Docs

- [Android Views: View.setContentDescription](https://developer.android.com/reference/android/view/View#setContentDescription(java.lang.CharSequence))

## Test results

Every result below is a real test, by a real person, using a real screen reader. The tests are in [tests.md](../tests.md). The tests cover screen readers only. Voice control has not been tested.

| Platform | Results | Date |
| --- | --- | --- |
| Android, Android Views, TalkBack | [results/android-views.md](results/android-views.md) | 22 Nov 2026 |

Back to [`aria-label`](../README.md).
