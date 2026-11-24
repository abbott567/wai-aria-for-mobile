package uk.co.craigabbott.a11yprobe.compose.attributes

import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.padding
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.Star
import androidx.compose.material3.Button
import androidx.compose.material3.Icon
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.semantics.clearAndSetSemantics
import androidx.compose.ui.semantics.hideFromAccessibility
import androidx.compose.ui.semantics.semantics
import androidx.compose.ui.unit.dp
import uk.co.craigabbott.a11yprobe.compose.Caption

/**
 * The aria-hidden screen. Each example sits between its markers, which carry its caption, and beside the text
 * "Featured item". Every star but one has a description, so it would be read if nothing hid it.
 */
@Composable
fun AriaHidden() {
    val row = Modifier.padding(vertical = 4.dp)

    Caption("Hidden image")
    Row(row, verticalAlignment = Alignment.CenterVertically) {
        // example: Hidden image
        Icon(
            Icons.Filled.Star,
            contentDescription = "Star",
            modifier = Modifier.semantics { hideFromAccessibility() }
        )
        // end example

        Text(" Featured item")
    }

    Caption("Hidden text")
    Row(row, verticalAlignment = Alignment.CenterVertically) {
        // example: Hidden text
        Text("New", Modifier.semantics { hideFromAccessibility() })
        // end example

        Text(" Featured item")
    }

    // An empty clearAndSetSemantics wipes everything inside the group, so nothing in it can be reached.
    Caption("Hidden with everything inside it")
    Row(row, verticalAlignment = Alignment.CenterVertically) {
        // example: Hidden with everything inside it
        Row(Modifier.clearAndSetSemantics { }, verticalAlignment = Alignment.CenterVertically) {
            Icon(Icons.Filled.Star, contentDescription = "Star")
            Text(" New")
        }
        // end example

        Text(" Featured item")
    }

    // Compose has no setting for "not hidden": leaving hideFromAccessibility off is the only way to say it.
    Caption("Set to not hidden")
    Row(row, verticalAlignment = Alignment.CenterVertically) {
        // example: Set to not hidden
        Icon(Icons.Filled.Star, contentDescription = "Star")
        // end example

        Text(" Featured item")
    }

    Caption("Not set")
    Row(row, verticalAlignment = Alignment.CenterVertically) {
        // example: Not set
        Icon(Icons.Filled.Star, contentDescription = "Star")
        // end example

        Text(" Featured item")
    }

    // An image with no name and nothing set, like an image with no alt text on the web. Compose asks for a
    // description on every icon; null is how to give it none.
    Caption("Not set, with no name")
    Row(row, verticalAlignment = Alignment.CenterVertically) {
        // example: Not set, with no name
        Icon(Icons.Filled.Star, contentDescription = null)
        // end example

        Text(" Featured item")
    }

    // A mistake, shown on purpose so that it can be heard: ARIA in HTML says not to hide focusable elements.
    Caption("Don't: hide a control")
    Row(row, verticalAlignment = Alignment.CenterVertically) {
        // example: Don't: hide a control
        Button(
            onClick = { },
            modifier = Modifier.semantics { hideFromAccessibility() }
        ) {
            Text("Save")
        }
        // end example

        Text(" Featured item")
    }

    // A mistake, shown on purpose so that it can be heard: hideFromAccessibility hid the group only, and TalkBack
    // still read the star and "New" inside it (heard by hand on 23 November 2026).
    Caption("Don't: hide a group with hideFromAccessibility")
    Row(row, verticalAlignment = Alignment.CenterVertically) {
        // example: Don't: hide a group with hideFromAccessibility
        Row(Modifier.semantics { hideFromAccessibility() }, verticalAlignment = Alignment.CenterVertically) {
            Icon(Icons.Filled.Star, contentDescription = "Star")
            Text(" New")
        }
        // end example

        Text(" Featured item")
    }
}
