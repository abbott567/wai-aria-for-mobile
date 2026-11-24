---
rating: Exact
---
There is a dedicated API, and the same behaviour can be achieved as with `aria-label` on the web.

Set `contentDescription` on the element. TalkBack will announce the assigned label along with the element's role.

## An icon with no text

TalkBack announces "Search, button, double tap to activate".

{{ do }}

## Visible text replaced

TalkBack announces "Close, button, double tap to activate". The "X" is not read.

{{ do }}

## Docs

- [Android Views: View.setContentDescription](https://developer.android.com/reference/android/view/View#setContentDescription(java.lang.CharSequence))
