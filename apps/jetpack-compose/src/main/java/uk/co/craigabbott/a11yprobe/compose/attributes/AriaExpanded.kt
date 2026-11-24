package uk.co.craigabbott.a11yprobe.compose.attributes

import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.automirrored.filled.KeyboardArrowRight
import androidx.compose.material.icons.filled.KeyboardArrowDown
import androidx.compose.material3.Button
import androidx.compose.material3.Icon
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Modifier
import androidx.compose.ui.semantics.collapse
import androidx.compose.ui.semantics.expand
import androidx.compose.ui.semantics.semantics
import uk.co.craigabbott.a11yprobe.compose.Caption

/**
 * The aria-expanded screen. Each example sits between its markers, which carry its caption. The arrow on a button
 * points right when collapsed and down when expanded. It has no description, so it is not read.
 */
@Composable
fun AriaExpanded() {
    // Compose has no expanded state as such. A collapsed button offers the expand action, and an expanded one the
    // collapse action.
    Caption("Collapsed or expanded")

    // example: Collapsed or expanded
    var delivery by remember { mutableStateOf(false) }

    Button(
        onClick = { delivery = !delivery },
        modifier = Modifier.semantics {
            if (delivery) collapse { delivery = false; true } else expand { delivery = true; true }
        }
    ) {
        Icon(if (delivery) Icons.Filled.KeyboardArrowDown else Icons.AutoMirrored.Filled.KeyboardArrowRight, contentDescription = null)
        Text("Delivery options")
    }
    if (delivery) Text("Standard delivery takes 3 to 5 working days.")
    // end example

    Caption("Not set")

    // example: Not set
    Button(onClick = { }) {
        Text("Contact us")
    }
    // end example

    // A mistake, shown on purpose so that it can be heard: the arrow turns and the text shows, but no state is given.
    Caption("Don't: leave the state off")

    // example: Don't: leave the state off
    var returns by remember { mutableStateOf(false) }

    Button(onClick = { returns = !returns }) {
        Icon(if (returns) Icons.Filled.KeyboardArrowDown else Icons.AutoMirrored.Filled.KeyboardArrowRight, contentDescription = null)
        Text("Returns policy")
    }
    if (returns) Text("You can return an item within 30 days.")
    // end example
}
