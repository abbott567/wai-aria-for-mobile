package uk.co.craigabbott.a11yprobe.compose.attributes

import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.Search
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.ui.Modifier
import androidx.compose.ui.semantics.clearAndSetSemantics
import androidx.compose.ui.semantics.contentDescription
import androidx.compose.ui.semantics.semantics
import uk.co.craigabbott.a11yprobe.compose.Caption

/** The aria-label screen. Each example sits between its markers, which carry its caption. */
@Composable
fun AriaLabel() {
    Caption("An icon with no text")

    // example: An icon with no text
    IconButton(onClick = { }) {
        Icon(Icons.Default.Search, contentDescription = "Search")
    }
    // end example

    // The clearing call sits on the text, not the button. On the button it also wiped the button's tap action,
    // and TalkBack gave no "double tap to activate" hint (heard by hand on 20 November 2026).
    Caption("Visible text replaced")

    // example: Visible text replaced
    IconButton(onClick = { }) {
        Text("X", Modifier.clearAndSetSemantics { contentDescription = "Close" })
    }
    // end example

    // A mistake, shown on purpose so that it can be heard: the page says not to do this. The description is added
    // to the button's text here, not put in its place.
    Caption("Don't: the ordinary semantics modifier")

    // example: Don't: the ordinary semantics modifier
    IconButton(
        onClick = { },
        modifier = Modifier.semantics { contentDescription = "Close" }
    ) {
        Text("X")
    }
    // end example
}
