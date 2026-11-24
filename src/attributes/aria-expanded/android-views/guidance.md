---
rating: Exact
---
There is a dedicated API, and TalkBack announces the state when the button is reached and when it changes, as on the web. It needs Android 16 or later, and TalkBack says "Fully expanded" rather than "expanded".

In an accessibility delegate, call `setExpandedState` with `EXPANDED_STATE_COLLAPSED` or `EXPANDED_STATE_FULL`. When the state changes, send a content change event of the type `CONTENT_CHANGE_TYPE_EXPANDED`.

Send the event only while an accessibility service is running, by checking `AccessibilityManager.isEnabled` first. `sendAccessibilityEventUnchecked` throws an `IllegalStateException` when none is, which closes the app. That was seen on 24 November 2026, when the button was pressed with TalkBack off.

## Collapsed or expanded

TalkBack announces "Collapsed, delivery options, button, double tap to activate". After a double tap it announces "Fully expanded", and after another, "Collapsed". Coming back to it while it is expanded, TalkBack announces "Fully expanded, delivery options, button, double tap to activate", and the text it shows, "Standard delivery takes 3 to 5 working days", is reached next to it.

{{ do }}

Android 15 and earlier have no expanded state. That has not been tested.

## Not set

TalkBack announces "Contact us, button, double tap to activate", with nothing about being expanded or collapsed. A double tap announces nothing.

Leave the state unset only when the button does not show or hide anything. If it does, it needs a state. See "Don't: leave the state off".

{{ do }}

## Don't: leave the state off

Do not show or hide content without giving the button a state. When tested in November 2026, TalkBack announced only "Returns policy, button, double tap to activate", and a double tap announced nothing, whether the text was shown or hidden. The user is never told that there is more to read.

{{ dont }}

## Docs

- [Android Views: AccessibilityNodeInfo.setExpandedState](https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo#setExpandedState(int))
- [Android Views: AccessibilityEvent.CONTENT_CHANGE_TYPE_EXPANDED](https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#CONTENT_CHANGE_TYPE_EXPANDED)
- [Android Views: AccessibilityManager.isEnabled](https://developer.android.com/reference/android/view/accessibility/AccessibilityManager#isEnabled())
