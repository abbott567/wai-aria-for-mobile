@file:OptIn(ExperimentalMaterial3Api::class)

package uk.co.craigabbott.a11yprobe.compose

import android.widget.Button
import android.widget.Switch
import androidx.compose.foundation.background
import androidx.compose.foundation.Image
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.Search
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

// The 44 entries. One composable per entry, each with its own state, in Jetpack Compose only.

val stateEntries = listOf(
    Entry(1, "aria-label") { Entry01() }, Entry(2, "aria-labelledby") { Entry02() }, Entry(3, "aria-describedby") { Entry03() },
    Entry(4, "aria-hidden") { Entry04() }, Entry(5, "aria-expanded") { Entry05() }, Entry(6, "aria-checked") { Entry06() },
    Entry(7, "aria-selected") { Entry07() }, Entry(8, "aria-pressed") { Entry08() }, Entry(9, "aria-disabled") { Entry09() },
    Entry(10, "aria-current") { Entry10() }, Entry(11, "aria-busy") { Entry11() }, Entry(12, "aria-invalid") { Entry12() },
    Entry(13, "aria-live") { Entry13() }, Entry(14, "aria-modal") { Entry14() }, Entry(15, "aria-valuenow") { Entry15() },
    Entry(16, "aria-haspopup") { Entry16() }, Entry(17, "aria-level") { Entry17() }, Entry(18, "aria-posinset") { Entry18() },
    Entry(19, "aria-required") { Entry19() }, Entry(20, "aria-roledescription") { Entry20() }, Entry(21, "aria-controls") { Entry21() },
)

val roleEntries = listOf(
    Entry(22, "button") { Entry22() }, Entry(23, "link") { Entry23() }, Entry(24, "checkbox") { Entry24() },
    Entry(25, "radio") { Entry25() }, Entry(26, "switch") { Entry26() }, Entry(27, "textbox") { Entry27() },
    Entry(28, "combobox") { Entry28() }, Entry(29, "slider") { Entry29() }, Entry(30, "spinbutton") { Entry30() },
    Entry(31, "progressbar") { Entry31() }, Entry(32, "heading") { Entry32() }, Entry(33, "img") { Entry33() },
    Entry(34, "list") { Entry34() }, Entry(35, "table") { Entry35() }, Entry(36, "tablist") { Entry36() },
    Entry(37, "menu") { Entry37() }, Entry(38, "dialog") { Entry38() }, Entry(39, "alert") { Entry39() },
    Entry(40, "tooltip") { Entry40() }, Entry(41, "group") { Entry41() }, Entry(42, "landmarks") { Entry42() },
    Entry(43, "separator") { Entry43() }, Entry(44, "presentation") { Entry44() },
)

// ---- States and properties ---------------------------------------------------------------------

@Composable fun Entry01() {   // aria-label
    Variant("Replace the name")
    // The clearing call sits on the glyph, not the button. On the button it also wiped the button's tap action,
    // and TalkBack gave no "double tap to activate" hint (heard by hand on 20 November 2026).
    IconButton(onClick = {}) { Text("🔍", Modifier.clearAndSetSemantics { contentDescription = "Search" }) }
    Variant("Icon with a description")
    IconButton(onClick = {}) { Icon(Icons.Default.Search, contentDescription = "Search") }

}

@Composable fun Entry02() {   // aria-labelledby
    var postcode by remember { mutableStateOf("") }
    TextField(value = postcode, onValueChange = { postcode = it }, label = { Text("Postcode") })

}

@Composable fun Entry03() {   // aria-describedby
    Button(onClick = {}, modifier = Modifier.clearAndSetSemantics { contentDescription = "Open report, opens in a new window"; role = Role.Button }) { Text("Open report") }

}

@Composable fun Entry04() {   // aria-hidden
    Row { Text("★", Modifier.semantics { hideFromAccessibility() }); Text(" Featured item") }

}

@Composable fun Entry05() {   // aria-expanded
    var expanded by remember { mutableStateOf(false) }
    var expanded2 by remember { mutableStateOf(false) }
    Variant("Add the expand and collapse actions")
    Button(onClick = { expanded = !expanded }, modifier = Modifier.semantics {
        if (expanded) collapse { expanded = false; true } else expand { expanded = true; true }
    }) { Text("Show details") }
    Variant("Also announce the change")
    Button(onClick = { expanded2 = !expanded2 }, modifier = Modifier.semantics {
        stateDescription = if (expanded2) "Expanded" else "Collapsed"
        if (expanded2) collapse { expanded2 = false; true } else expand { expanded2 = true; true }
    }) { Text("Show details") }
    if (expanded || expanded2) Text("Delivery takes 3 to 5 days.")

}

@Composable fun Entry06() {   // aria-checked
    var agreed by remember { mutableStateOf(true) }
    Row(Modifier.toggleable(value = agreed, role = Role.Checkbox, onValueChange = { agreed = it })
        .semantics { stateDescription = if (agreed) "ticked" else "not ticked" }, verticalAlignment = Alignment.CenterVertically) {
        Checkbox(checked = agreed, onCheckedChange = null); Text("Agree to terms")
    }
    Row(Modifier.triStateToggleable(state = ToggleableState.Indeterminate, role = Role.Checkbox, onClick = {}), verticalAlignment = Alignment.CenterVertically) {
        TriStateCheckbox(state = ToggleableState.Indeterminate, onClick = null); Text("Select all")
    }

}

@Composable fun Entry07() {   // aria-selected
    var inbox by remember { mutableIntStateOf(0) }
    Row(Modifier.selectableGroup()) {
        listOf("Inbox", "Sent").forEachIndexed { i, t ->
            Text(t, Modifier.padding(8.dp).selectable(selected = inbox == i, role = Role.Tab, onClick = { inbox = i }).background(if (inbox == i) Color(0x3336A0FF) else Color.Transparent))
        }
    }

}

@Composable fun Entry08() {   // aria-pressed
    var bold by remember { mutableStateOf(true) }
    Row(Modifier.toggleable(value = bold, role = Role.Switch, onValueChange = { bold = it }), verticalAlignment = Alignment.CenterVertically) {
        // The drawn letter is decoration. Left in, TalkBack read it as part of the name: "capital B, Bold".
        Text("B", style = MaterialTheme.typography.titleLarge, modifier = Modifier.padding(8.dp).clearAndSetSemantics {}); Text("Bold")
    }

}

@Composable fun Entry09() {   // aria-disabled
    Button(onClick = {}, enabled = false) { Text("Submit") }
}

@Composable fun Entry10() {   // aria-current
    Row { listOf("Home", "Orders", "Account").forEachIndexed { i, t -> Text(t, Modifier.padding(8.dp).semantics { role = Role.Button; selected = i == 0 }) } }

}

@Composable fun Entry11() {   // aria-busy
    var loading by remember { mutableStateOf("Not started") }
    Button(onClick = { loading = "Loading results"; }) { Text("Load results") }
    Text(loading, Modifier.semantics { liveRegion = LiveRegionMode.Polite; contentDescription = loading })
    LaunchedEffect(loading) { if (loading == "Loading results") { kotlinx.coroutines.delay(2000); loading = "3 results loaded" } }

}

@Composable fun Entry12() {   // aria-invalid + aria-errormessage
    var email by remember { mutableStateOf("craig@") }
    var showError by remember { mutableStateOf(false) }
    TextField(value = email, onValueChange = { email = it; showError = false }, label = { Text("Email") }, isError = showError,
        supportingText = { if (showError) Text("Enter an email address in the correct format") },
        modifier = Modifier.semantics { if (showError) error("Enter an email address in the correct format") })
    Button(onClick = { showError = !email.contains("@") || email.endsWith("@") }) { Text("Validate") }

}

@Composable fun Entry13() {   // aria-live
    var basket by remember { mutableIntStateOf(0) }
    Button(onClick = { basket++ }) { Text("Add item") }
    Text("$basket items in basket", Modifier.semantics { liveRegion = LiveRegionMode.Polite; contentDescription = "$basket items in basket" })

}

@Composable fun Entry14() {   // aria-modal
    var showModal by remember { mutableStateOf(false) }
    Button(onClick = { showModal = true }) { Text("Delete item") }
    if (showModal) AlertDialog(onDismissRequest = { showModal = false }, title = { Text("Delete this item?") }, text = { Text("This cannot be undone.") },
        confirmButton = { TextButton(onClick = { showModal = false }) { Text("Delete") } }, dismissButton = { TextButton(onClick = { showModal = false }) { Text("Cancel") } })

}

@Composable fun Entry15() {   // aria-valuenow / valuemin / valuemax / valuetext
    var volume by remember { mutableIntStateOf(40) }
    Box(Modifier.fillMaxWidth().height(12.dp).background(Color.LightGray)
        .progressSemantics(volume.toFloat(), 0f..100f)
        .semantics { contentDescription = "Volume"; stateDescription = "$volume percent"; setProgress { volume = it.toInt(); true } }) {
        Box(Modifier.fillMaxWidth(volume / 100f).height(12.dp).background(Color.Blue))
    }

}

@Composable fun Entry16() {   // aria-haspopup
    var menuOpen by remember { mutableStateOf(false) }
    Box {
        Button(onClick = { menuOpen = true }, modifier = Modifier.semantics { role = Role.DropdownList }) { Text("Options") }
        DropdownMenu(expanded = menuOpen, onDismissRequest = { menuOpen = false }) { DropdownMenuItem(text = { Text("Rename") }, onClick = { menuOpen = false }); DropdownMenuItem(text = { Text("Delete") }, onClick = { menuOpen = false }) }
    }

}

@Composable fun Entry17() {   // aria-level
    Text("Delivery", style = MaterialTheme.typography.titleLarge, modifier = Modifier.semantics { heading() })
}

@Composable fun Entry18() {   // aria-posinset / aria-setsize
    Column(Modifier.semantics { collectionInfo = CollectionInfo(rowCount = 3, columnCount = 1) }) {
        listOf("Apples", "Pears", "Plums").forEachIndexed { i, t -> Text(t, Modifier.semantics { collectionItemInfo = CollectionItemInfo(i, 1, 0, 1) }) }
    }

}

@Composable fun Entry19() {   // aria-required
    var name by remember { mutableStateOf("") }
    TextField(value = name, onValueChange = { name = it }, label = { Text("Name (required)") })
}

@Composable fun Entry20() {   // aria-roledescription
    Text("Welcome to the tour", Modifier.semantics { contentDescription = "Welcome to the tour, slide" })
}

@Composable fun Entry21() {   // aria-controls / aria-owns / aria-flowto
    var showFilters by remember { mutableStateOf(false) }
    Column(Modifier.semantics { isTraversalGroup = true }) {
        Button(onClick = { showFilters = !showFilters }, modifier = Modifier.semantics { traversalIndex = 0f }) { Text("Toggle filters") }
        if (showFilters) Text("Filter panel content", Modifier.semantics { traversalIndex = 1f })
    }

}

// ---- Roles -------------------------------------------------------------------------------------

@Composable fun Entry22() {   // button
    Variant("Button")
    Button(onClick = {}) { Text("Save") }
    Variant("The button role")
    Text("Save", Modifier.clickable(role = Role.Button) {}.padding(8.dp))

}

@Composable fun Entry23() {   // link
    Variant("Inline links with LinkAnnotation")
    Text(buildAnnotatedString {
        append("Read the ")
        withLink(LinkAnnotation.Url("https://example.com", TextLinkStyles(SpanStyle(color = Color.Blue, textDecoration = TextDecoration.Underline)))) { append("delivery policy") }
        append(".")
    })
    Variant("Standalone link")
    Button(onClick = {}) { Text("Delivery policy") }

}

@Composable fun Entry24() {   // checkbox
    var updates by remember { mutableStateOf(true) }
    Row(Modifier.toggleable(value = updates, role = Role.Checkbox, onValueChange = { updates = it })
        .semantics { stateDescription = if (updates) "ticked" else "not ticked" }, verticalAlignment = Alignment.CenterVertically) { Checkbox(checked = updates, onCheckedChange = null); Text("Send me updates") }

}

@Composable fun Entry25() {   // radio / radiogroup
    var speed by remember { mutableStateOf("Standard") }
    Column(Modifier.selectableGroup()) {
        listOf("Standard", "Express").forEach { s ->
            Row(Modifier.selectable(selected = speed == s, role = Role.RadioButton, onClick = { speed = s }), verticalAlignment = Alignment.CenterVertically) { RadioButton(selected = speed == s, onClick = null); Text(s) }
        }
    }

}

@Composable fun Entry26() {   // switch
    var notify by remember { mutableStateOf(true) }
    Row(Modifier.toggleable(value = notify, role = Role.Switch, onValueChange = { notify = it }), verticalAlignment = Alignment.CenterVertically) { Switch(checked = notify, onCheckedChange = null); Text("Notifications") }

}

@Composable fun Entry27() {   // textbox / searchbox
    var town by remember { mutableStateOf("") }
    var query by remember { mutableStateOf("") }
    TextField(value = town, onValueChange = { town = it }, label = { Text("Town") })
    TextField(value = query, onValueChange = { query = it }, label = { Text("Search") })

}

@Composable fun Entry28() {   // combobox / listbox / option
    var countryOpen by remember { mutableStateOf(false) }
    var country by remember { mutableStateOf("United Kingdom") }
    ExposedDropdownMenuBox(expanded = countryOpen, onExpandedChange = { countryOpen = it }) {
        TextField(value = country, onValueChange = {}, readOnly = true, label = { Text("Country") }, modifier = Modifier.menuAnchor(MenuAnchorType.PrimaryNotEditable))
        ExposedDropdownMenu(expanded = countryOpen, onDismissRequest = { countryOpen = false }) {
            listOf("United Kingdom", "Ireland", "France").forEach { c -> DropdownMenuItem(text = { Text(c) }, onClick = { country = c; countryOpen = false }) }
        }
    }

}

@Composable fun Entry29() {   // slider
    var brightness by remember { mutableFloatStateOf(60f) }
    Slider(value = brightness, onValueChange = { brightness = it }, valueRange = 0f..100f, modifier = Modifier.semantics { contentDescription = "Brightness" })
}

@Composable fun Entry30() {   // spinbutton
    var quantity by remember { mutableIntStateOf(2) }
    // One element for the screen reader: the name, the value and the range. What is drawn inside, the minus and plus
    // for a finger included, is cleared from it; left in, TalkBack read "Dash, button" and "+, button" and no name.
    Row(verticalAlignment = Alignment.CenterVertically, modifier = Modifier.progressSemantics(quantity.toFloat(), 1f..10f, 8).clearAndSetSemantics { contentDescription = "Quantity"; stateDescription = "$quantity"; setProgress { quantity = it.toInt().coerceIn(1, 10); true } }) {
        Text("Quantity", Modifier.padding(end = 8.dp)); IconButton(onClick = { if (quantity > 1) quantity-- }) { Text("-") }; Text("$quantity"); IconButton(onClick = { if (quantity < 10) quantity++ }) { Text("+") }
    }

}

@Composable fun Entry31() {   // progressbar
    LinearProgressIndicator(progress = { 0.7f }, modifier = Modifier.fillMaxWidth().semantics { contentDescription = "Upload" })
    LinearProgressIndicator(modifier = Modifier.fillMaxWidth().semantics { contentDescription = "Working" })

}

@Composable fun Entry32() {   // heading
    Text("Your basket", style = MaterialTheme.typography.titleMedium, modifier = Modifier.semantics { heading() })
}

@Composable fun Entry33() {   // img
    Image(painter = androidx.compose.ui.res.painterResource(android.R.drawable.ic_menu_gallery), contentDescription = "A red bicycle leaning on a wall")
    Row { Image(painter = androidx.compose.ui.res.painterResource(android.R.drawable.ic_menu_gallery), contentDescription = null); Text(" Decorative image before this text") }

}

@Composable fun Entry34() {   // list / listitem
    Column(Modifier.semantics { collectionInfo = CollectionInfo(3, 1) }) { listOf("Apples", "Pears", "Plums").forEachIndexed { i, t -> Text(t, Modifier.semantics { collectionItemInfo = CollectionItemInfo(i, 1, 0, 1) }) } }

}

@Composable fun Entry35() {   // table / grid / row / cell
    val rows = listOf(listOf("Item", "Price"), listOf("Apples", "£1.20"), listOf("Pears", "£1.50"))
    Column(Modifier.semantics { collectionInfo = CollectionInfo(3, 2); contentDescription = "Prices" }) {
        rows.forEachIndexed { r, row -> Row { row.forEachIndexed { c, cell -> Text(cell, Modifier.width(120.dp).semantics { collectionItemInfo = CollectionItemInfo(r, 1, c, 1) }) } } }
    }

}

@Composable fun Entry36() {   // tablist / tab / tabpanel
    var tab by remember { mutableIntStateOf(0) }
    TabRow(selectedTabIndex = tab) { listOf("Summary", "Items").forEachIndexed { i, t -> Tab(selected = tab == i, onClick = { tab = i }, text = { Text(t) }) } }
    Text(if (tab == 0) "Two items, £2.70" else "Apples, Pears")

}

@Composable fun Entry37() {   // menu / menuitem
    var editOpen by remember { mutableStateOf(false) }
    Box {
        Button(onClick = { editOpen = true }, modifier = Modifier.semantics { role = Role.DropdownList }) { Text("Edit") }
        DropdownMenu(expanded = editOpen, onDismissRequest = { editOpen = false }) { listOf("Cut", "Copy", "Paste").forEach { DropdownMenuItem(text = { Text(it) }, onClick = { editOpen = false }) } }
    }

}

@Composable fun Entry38() {   // dialog / alertdialog
    var showDialog by remember { mutableStateOf(false) }
    var showAlert by remember { mutableStateOf(false) }
    Row { Button(onClick = { showDialog = true }) { Text("Open dialog") }; Spacer(Modifier.width(8.dp)); Button(onClick = { showAlert = true }) { Text("Open alert dialog") } }
    if (showDialog) Dialog(onDismissRequest = { showDialog = false }) {
        Surface { Column(Modifier.padding(16.dp)) { Text("Edit name", style = MaterialTheme.typography.titleMedium, modifier = Modifier.semantics { heading() }); Button(onClick = { showDialog = false }) { Text("Done") } } }
    }
    if (showAlert) AlertDialog(onDismissRequest = { showAlert = false }, title = { Text("Discard changes?") }, confirmButton = { TextButton(onClick = { showAlert = false }) { Text("Discard") } }, dismissButton = { TextButton(onClick = { showAlert = false }) { Text("Keep") } })

}

@Composable fun Entry39() {   // alert / status
    var status by remember { mutableStateOf("") }
    var alert by remember { mutableStateOf("") }
    Row { Button(onClick = { status = "Saved at ${System.currentTimeMillis() % 100000}" }) { Text("Save draft") }; Spacer(Modifier.width(8.dp)); Button(onClick = { alert = "Connection lost" }) { Text("Break connection") } }
    Text(status, Modifier.semantics { liveRegion = LiveRegionMode.Polite; contentDescription = status })
    Text(alert, Modifier.semantics { liveRegion = LiveRegionMode.Assertive; contentDescription = alert })

}

@Composable fun Entry40() {   // tooltip
    TooltipBox(positionProvider = TooltipDefaults.rememberPlainTooltipPositionProvider(), tooltip = { PlainTooltip { Text("Prices include VAT") } }, state = rememberTooltipState()) {
        Button(onClick = {}, modifier = Modifier.semantics { contentDescription = "Info, prices include VAT" }) { Text("Info") }
    }

}

@Composable fun Entry41() {   // group / region
    Variant("Keep the children together")
    Row(Modifier.semantics { isTraversalGroup = true; contentDescription = "Delivery options" }) { Button(onClick = {}) { Text("Standard") }; Spacer(Modifier.width(8.dp)); Button(onClick = {}) { Text("Express") } }
    Variant("Merge into one element")
    Row(Modifier.semantics(mergeDescendants = true) {}) { Text("Two items, "); Text("£2.70") }
    Variant("Region")
    Column(Modifier.semantics { paneTitle = "Basket summary" }) { Text("Region with a pane title") }

}

@Composable fun Entry42() {   // banner / navigation / main / contentinfo
    Column(Modifier.semantics { paneTitle = "Navigation" }) { Text("Landmarks have no equivalent; this is a pane title.") }
}

@Composable fun Entry43() {   // separator
    Text("Before the rule"); HorizontalDivider(); Text("After the rule")
}

@Composable fun Entry44() {   // presentation / none
    Text("▢", Modifier.clearAndSetSemantics {})
    Text("Text after a presentational image")

}
