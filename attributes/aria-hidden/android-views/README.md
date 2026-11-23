# `aria-hidden` in Android Views

**On the web:** Removes an element, and all of its children from the accessibility tree, so nothing is announced.

This page is the Android Views part of the [`aria-hidden` guide](../README.md), which has the values the attribute can take and the examples every test app shows. Every "Do" example below is the code in the Android Views test app. What a screen reader announces is quoted from the [test results](#test-results).

**Exact**: There is a dedicated API, and the same behaviour can be achieved as with `aria-hidden` on the web.

Set `importantForAccessibility` on the element. `IMPORTANT_FOR_ACCESSIBILITY_NO` hides the element itself. `IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS` also hides everything inside it.

## Hidden image

TalkBack announces "Featured item". Touching the star announces nothing.

Do:
```kotlin
ImageView(context).apply {
    setImageResource(android.R.drawable.star_big_on)
    contentDescription = "Star"
    importantForAccessibility = View.IMPORTANT_FOR_ACCESSIBILITY_NO
}
```

## Hidden text

TalkBack announces "Featured item". Touching "New" announces nothing.

Do:
```kotlin
TextView(context).apply {
    text = "New"
    importantForAccessibility = View.IMPORTANT_FOR_ACCESSIBILITY_NO
}
```

## Hidden with everything inside it

TalkBack announces "Featured item". Touching the star or "New" announces nothing.

Do:
```kotlin
LinearLayout(context).apply {
    addView(star)
    addView(new)
    importantForAccessibility = View.IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS
}
```

## Set to not hidden

TalkBack announces "Star, image", then "Featured item". Touching the star announces "Star, image".

Do:
```kotlin
star.importantForAccessibility = View.IMPORTANT_FOR_ACCESSIBILITY_YES
```

## Not set

TalkBack announces "Star, image", then "Featured item", the same as when set to not hidden. Touching the star announces "Star, image".

Do:
```kotlin
ImageView(context).apply {
    setImageResource(android.R.drawable.star_big_on)
    contentDescription = "Star"
}
```

## Not set, with no name

A star with no name and nothing set. TalkBack announces only "Featured item", and touching the star announces nothing, so a decorative image with no `contentDescription` needs nothing doing to it.

Do:
```kotlin
ImageView(context).apply {
    setImageResource(android.R.drawable.star_big_on)
}
```

## Don't: hide a control

Do not hide a control, as TalkBack cannot reach it at all, so all of its functionality is lost for TalkBack users. When tested in November 2026, TalkBack announced only "Featured item", and touching the "Save" button announced nothing.

Don't:
```kotlin
Button(context).apply {
    text = "Save"
    importantForAccessibility = View.IMPORTANT_FOR_ACCESSIBILITY_NO
}
```

## Docs

- [Android Views: View.setImportantForAccessibility](https://developer.android.com/reference/android/view/View#setImportantForAccessibility(int))

## Test results

Every result below is a real test, by a real person, using a real screen reader. The tests are in [tests.md](../tests.md). The tests cover screen readers only. Voice control has not been tested.

| Platform | Results | Date |
| --- | --- | --- |
| Android, Android Views, TalkBack | [results/android-views.md](results/android-views.md) | 23 Nov 2026 |

Back to [`aria-hidden`](../README.md).
