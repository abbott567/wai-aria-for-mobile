## Mobile

1. Swipe right through everything that makes up each element
2. Double tap each example and wait three seconds
3. Swipe away and come back to each example
4. Double tap each example again and wait three seconds

## Web

1. Move right through everything that makes up each element
2. Press the space bar on each example and wait three seconds
3. Move away and come back to each example
4. Press the space bar on each example again and wait three seconds

## Notes

Every app has the same three examples:

1. Collapsed or expanded: "Delivery options", a button that starts collapsed. Each press shows or hides "Standard delivery takes 3 to 5 working days." just below it.

2. Not set: "Contact us", a plain button that shows or hides nothing.

3. Don't: leave the state off: "Returns policy", a button with an arrow that turns as it shows or hides "You can return an item within 30 days.", but no state given to the screen reader. It is a mistake shown on purpose, so that what goes wrong can be heard.

Every test covers every example, in the order they are on the screen, with each example under its caption.

"Contact us" does nothing when pressed, so in tests 2 and 4 it should say nothing about being expanded or collapsed.

In test 1, listen for whether each button says whether it is expanded or collapsed, and whether "Contact us" says nothing about it.

In tests 2 and 4, listen for whether the new state is announced when it changes.

In test 3, after coming back to a button that is expanded, swipe right once more, to hear whether the text it shows comes next.

Do tests 2, 3 and 4 on one example before moving on to the next, so that each test follows on from the one before.
