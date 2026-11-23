@file:OptIn(ExperimentalMaterial3Api::class)

package uk.co.craigabbott.a11yprobe.compose

import android.widget.Button
import android.widget.Switch
import androidx.compose.foundation.background
import androidx.compose.foundation.Image
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.Search
import androidx.compose.material.icons.filled.Star
import androidx.compose.material.icons.filled.KeyboardArrowDown
import androidx.compose.material.icons.automirrored.filled.KeyboardArrowRight
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.progressSemantics
import androidx.compose.foundation.selection.selectable
import androidx.compose.foundation.selection.selectableGroup
import androidx.compose.foundation.selection.toggleable
import androidx.compose.foundation.selection.triStateToggleable
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.semantics.*
import androidx.compose.ui.state.ToggleableState
import androidx.compose.ui.text.LinkAnnotation
import androidx.compose.ui.text.SpanStyle
import androidx.compose.ui.text.TextLinkStyles
import androidx.compose.ui.text.buildAnnotatedString
import androidx.compose.ui.text.style.TextDecoration
import androidx.compose.ui.text.withLink
import androidx.compose.ui.unit.dp
import androidx.compose.ui.window.Dialog

// The attributes the guide covers so far. One composable for each, with its own state, in Jetpack Compose only.
// An entry's name is the attribute's name, the same as its folder under attributes/ in the repo.

val entries = listOf(
    Entry(1, "aria-label") { Entry01() },
    Entry(2, "aria-labelledby") { Entry02() },
    Entry(4, "aria-hidden") { Entry04() },
    Entry(6, "aria-checked") { Entry06() },
    Entry(7, "aria-expanded") { Entry07() },
)

@Composable fun Entry01() {   // aria-label
    Variant("An icon with no text")
    IconButton(onClick = {}) { Icon(Icons.Default.Search, contentDescription = "Search") }
    Variant("Visible text replaced")
    // The clearing call sits on the text, not the button. On the button it also wiped the button's tap action,
    // and TalkBack gave no "double tap to activate" hint (heard by hand on 20 November 2026).
    IconButton(onClick = {}) { Text("X", Modifier.clearAndSetSemantics { contentDescription = "Close" }) }
    // A mistake, shown on purpose so that it can be heard: the page says not to do this. The description is added
    // to the button's text here, not put in its place.
    Variant("Don't: the ordinary semantics modifier")
    IconButton(onClick = {}, modifier = Modifier.semantics { contentDescription = "Close" }) { Text("X") }
}

@Composable fun Entry02() {   // aria-labelledby
    var postcode by remember { mutableStateOf("") }
    var amount by remember { mutableStateOf("") }
    Variant("Named by one text element")
    TextField(value = postcode, onValueChange = { postcode = it }, label = { Text("Postcode") })
    Variant("Named by two text elements")
    TextField(value = amount, onValueChange = { amount = it }, label = { Text("Amount") }, suffix = { Text("in pounds") })
}

@Composable fun Entry04() {   // aria-hidden
    // Every star has a description, so it would be read if nothing hid it.
    @Composable fun Star(modifier: Modifier = Modifier) = Icon(Icons.Filled.Star, contentDescription = "Star", modifier = modifier)
    val hidden = Modifier.semantics { hideFromAccessibility() }
    val row = Modifier.padding(vertical = 4.dp)
    Variant("Hidden image")
    Row(row, verticalAlignment = Alignment.CenterVertically) { Star(hidden); Text(" Featured item") }
    Variant("Hidden text")
    Row(row, verticalAlignment = Alignment.CenterVertically) { Text("New", hidden); Text(" Featured item") }
    // An empty clearAndSetSemantics wipes everything inside the group, so nothing in it can be reached.
    Variant("Hidden with everything inside it")
    Row(row, verticalAlignment = Alignment.CenterVertically) {
        Row(Modifier.clearAndSetSemantics { }, verticalAlignment = Alignment.CenterVertically) { Star(); Text(" New") }
        Text(" Featured item")
    }
    // Compose has no setting for "not hidden": leaving hideFromAccessibility off is the only way to say it.
    Variant("Set to not hidden")
    Row(row, verticalAlignment = Alignment.CenterVertically) { Star(); Text(" Featured item") }
    Variant("Not set")
    Row(row, verticalAlignment = Alignment.CenterVertically) { Star(); Text(" Featured item") }
    // An image with no name and nothing set, like an image with no alt text on the web. Compose asks for a
    // description on every icon; null is how to give it none.
    Variant("Not set, with no name")
    Row(row, verticalAlignment = Alignment.CenterVertically) { Icon(Icons.Filled.Star, contentDescription = null); Text(" Featured item") }
    // A mistake, shown on purpose so that it can be heard: ARIA in HTML says not to hide focusable elements.
    Variant("Don't: hide a control")
    Row(row, verticalAlignment = Alignment.CenterVertically) { Button(onClick = {}, modifier = hidden) { Text("Save") }; Text(" Featured item") }
    // A mistake, shown on purpose so that it can be heard: hideFromAccessibility hid the group only, and TalkBack
    // still read the star and "New" inside it (heard by hand on 23 November 2026).
    Variant("Don't: hide a group with hideFromAccessibility")
    Row(row, verticalAlignment = Alignment.CenterVertically) {
        Row(hidden, verticalAlignment = Alignment.CenterVertically) { Star(); Text(" New") }
        Text(" Featured item")
    }
}

@Composable fun Entry06() {   // aria-checked
    var agreed by remember { mutableStateOf(true) }
    var selectAll by remember { mutableStateOf(ToggleableState.Indeterminate) }
    var rememberMe by remember { mutableStateOf(true) }
    Variant("Checked or unchecked")
    Row(Modifier.toggleable(value = agreed, role = Role.Checkbox, onValueChange = { agreed = it })
        .semantics { stateDescription = if (agreed) "ticked" else "not ticked" }, verticalAlignment = Alignment.CenterVertically) {
        Checkbox(checked = agreed, onCheckedChange = null); Text("Agree to terms")
    }
    // Indeterminate to start with. A press checks it, and after that it checks and unchecks.
    Variant("Indeterminate")
    Row(Modifier.triStateToggleable(state = selectAll, role = Role.Checkbox,
            onClick = { selectAll = if (selectAll == ToggleableState.On) ToggleableState.Off else ToggleableState.On })
        .semantics { stateDescription = when (selectAll) { ToggleableState.On -> "ticked"; ToggleableState.Off -> "not ticked"; else -> "partially ticked" } },
        verticalAlignment = Alignment.CenterVertically) {
        TriStateCheckbox(state = selectAll, onClick = null); Text("Select all")
    }
    Variant("Not set")
    Button(onClick = {}) { Text("Read the terms") }
    // A mistake, shown on purpose so that it can be heard: the checkmark is drawn, but the row is only clickable, so
    // no state is given.
    Variant("Don't: leave the state off")
    Row(Modifier.clickable { rememberMe = !rememberMe }, verticalAlignment = Alignment.CenterVertically) {
        Checkbox(checked = rememberMe, onCheckedChange = null); Text("Remember me")
    }
}

@Composable fun Entry07() {   // aria-expanded
    var delivery by remember { mutableStateOf(false) }
    var returns by remember { mutableStateOf(false) }
    // The arrow points right when collapsed and down when expanded. It has no description, so it is not read.
    @Composable fun Arrow(open: Boolean) =
        Icon(if (open) Icons.Filled.KeyboardArrowDown else Icons.AutoMirrored.Filled.KeyboardArrowRight, contentDescription = null)
    // Compose has no expanded state as such. A collapsed button offers the expand action, and an expanded one the
    // collapse action.
    Variant("Collapsed or expanded")
    Button(onClick = { delivery = !delivery }, modifier = Modifier.semantics {
        if (delivery) collapse { delivery = false; true } else expand { delivery = true; true }
    }) { Arrow(delivery); Text("Delivery options") }
    if (delivery) Text("Standard delivery takes 3 to 5 working days.")
    Variant("Not set")
    Button(onClick = {}) { Text("Contact us") }
    // A mistake, shown on purpose so that it can be heard: the arrow turns and the text shows, but no state is given.
    Variant("Don't: leave the state off")
    Button(onClick = { returns = !returns }) { Arrow(returns); Text("Returns policy") }
    if (returns) Text("You can return an item within 30 days.")
}
