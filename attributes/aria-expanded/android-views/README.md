# `aria-expanded` in Android Views

**On the web:** A control which shows and hides additional content announces whether it is expanded or collapsed. It announces when targeted and on a state change.

This page is the Android Views part of the [`aria-expanded` guide](../README.md), which has the values the attribute can take and the examples every test app shows. Every "Do" example below is the code in the Android Views test app. What a screen reader announces is quoted from the [test results](#test-results).

**Exact**: There is a dedicated API, and TalkBack announces the state when the button is reached and when it changes, as on the web. It needs Android 16 or later, and TalkBack says "Fully expanded" rather than "expanded".

In an accessibility delegate, call `setExpandedState` with `EXPANDED_STATE_COLLAPSED` or `EXPANDED_STATE_FULL`. When the state changes, send a content change event of the type `CONTENT_CHANGE_TYPE_EXPANDED`.

## Collapsed or expanded

TalkBack announces "Collapsed, delivery options, button, double tap to activate". After a double tap it announces "Fully expanded", and after another, "Collapsed". Coming back to it while it is expanded, TalkBack announces "Fully expanded, delivery options, button, double tap to activate", and the text it shows, "Standard delivery takes 3 to 5 working days", is reached next to it.

Do:
```kotlin
val details = TextView(context).apply { text = "Standard delivery takes 3 to 5 working days."; visibility = View.GONE }
val delivery = Button(context).apply { text = "Delivery options" }

delivery.accessibilityDelegate = object : View.AccessibilityDelegate() {
    override fun onInitializeAccessibilityNodeInfo(host: View, info: AccessibilityNodeInfo) {
        super.onInitializeAccessibilityNodeInfo(host, info)
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.BAKLAVA) {
            info.setExpandedState(
                if (details.visibility == View.VISIBLE) AccessibilityNodeInfo.EXPANDED_STATE_FULL
                else AccessibilityNodeInfo.EXPANDED_STATE_COLLAPSED)
        }
    }
}
delivery.setOnClickListener {
    details.visibility = if (details.visibility == View.VISIBLE) View.GONE else View.VISIBLE
    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.BAKLAVA) {
        delivery.sendAccessibilityEventUnchecked(AccessibilityEvent(AccessibilityEvent.TYPE_WINDOW_CONTENT_CHANGED).apply {
            contentChangeTypes = AccessibilityEvent.CONTENT_CHANGE_TYPE_EXPANDED
        })
    }
}
```

Android 15 and earlier have no expanded state. That has not been tested.

## Not set

TalkBack announces "Contact us, button, double tap to activate", with nothing about being expanded or collapsed. A double tap announces nothing.

Leave the state unset only when the button does not show or hide anything. If it does, it needs a state. See "Don't: leave the state off".

Do:
```kotlin
val contact = Button(context).apply { text = "Contact us" }
```

## Don't: leave the state off

Do not show or hide content without giving the button a state. When tested in November 2026, TalkBack announced only "Returns policy, button, double tap to activate", and a double tap announced nothing, whether the text was shown or hidden. The user is never told that there is more to read.

Don't:
```kotlin
val returns = Button(context).apply { text = "Returns policy" }
returns.setOnClickListener {
    policy.visibility = if (policy.visibility == View.VISIBLE) View.GONE else View.VISIBLE
}
```

## Docs

- [Android Views: AccessibilityNodeInfo.setExpandedState](https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setExpandedState(int))
- [Android Views: AccessibilityEvent.CONTENT_CHANGE_TYPE_EXPANDED](https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#CONTENT_CHANGE_TYPE_EXPANDED)

## Test results

Every result below is a real test, by a real person, using a real screen reader. The tests are in [tests.md](../tests.md). The tests cover screen readers only. Voice control has not been tested.

| Platform | Results | Date |
| --- | --- | --- |
| Android, Android Views, TalkBack | [results/android-views.md](results/android-views.md) | 23 Nov 2026 |

Back to [`aria-expanded`](../README.md).
