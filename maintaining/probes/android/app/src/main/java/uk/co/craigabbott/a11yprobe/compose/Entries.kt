@file:OptIn(ExperimentalMaterial3Api::class)

package uk.co.craigabbott.a11yprobe.compose

import android.app.AlertDialog as ViewsAlertDialog
import android.os.Bundle
import android.view.View
import android.widget.Button
import android.widget.CheckBox
import android.widget.EditText
import android.widget.ImageView
import android.widget.LinearLayout
import android.widget.NumberPicker
import android.widget.PopupMenu
import android.widget.ProgressBar
import android.widget.SeekBar
import android.widget.Switch
import android.widget.TextView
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
import androidx.compose.ui.viewinterop.AndroidView
import androidx.compose.ui.window.Dialog
import androidx.core.view.AccessibilityDelegateCompat
import androidx.core.view.ViewCompat
import androidx.core.view.accessibility.AccessibilityNodeInfoCompat
import androidx.core.view.accessibility.AccessibilityNodeInfoCompat.AccessibilityActionCompat
import androidx.core.view.accessibility.AccessibilityNodeInfoCompat.CollectionInfoCompat
import androidx.core.view.accessibility.AccessibilityNodeInfoCompat.CollectionItemInfoCompat
import androidx.core.view.accessibility.AccessibilityNodeInfoCompat.RangeInfoCompat

// The 44 entries. One composable per entry, each with its own state, and on each screen one group for
// Jetpack Compose and one for Android Views.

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

/** A Views button with an optional node-info delegate and click handler. */
private fun viewsButton(ctx: android.content.Context, text: String, info: ((AccessibilityNodeInfoCompat) -> Unit)? = null, onClick: ((Button) -> Unit)? = null) =
    Button(ctx).apply {
        this.text = text
        if (info != null) nodeInfo(info)
        if (onClick != null) setOnClickListener { onClick(this) }
    }

/** A Views disclosure button: expand and collapse actions handled in performAccessibilityAction, optionally with a state description. */
private fun expandableViews(ctx: android.content.Context, label: String, announce: Boolean): View = LinearLayout(ctx).apply {
    orientation = LinearLayout.VERTICAL
    val panel = TextView(ctx).apply { text = "Delivery takes 3 to 5 days."; visibility = View.GONE }
    val button = Button(ctx).apply { text = label }
    fun open() = panel.visibility == View.VISIBLE
    fun toggle() { panel.visibility = if (open()) View.GONE else View.VISIBLE; if (announce) ViewCompat.setStateDescription(button, if (open()) "Expanded" else "Collapsed") }
    if (announce) ViewCompat.setStateDescription(button, "Collapsed")
    button.setOnClickListener { toggle() }
    ViewCompat.setAccessibilityDelegate(button, object : AccessibilityDelegateCompat() {
        override fun onInitializeAccessibilityNodeInfo(host: View, info: AccessibilityNodeInfoCompat) {
            super.onInitializeAccessibilityNodeInfo(host, info)
            info.addAction(if (open()) AccessibilityActionCompat.ACTION_COLLAPSE else AccessibilityActionCompat.ACTION_EXPAND)
        }
        override fun performAccessibilityAction(host: View, action: Int, args: Bundle?): Boolean {
            if (action == AccessibilityActionCompat.ACTION_EXPAND.id || action == AccessibilityActionCompat.ACTION_COLLAPSE.id) { toggle(); return true }
            return super.performAccessibilityAction(host, action, args)
        }
    })
    addView(button); addView(panel)
}


// ---- States and properties ---------------------------------------------------------------------

@Composable fun Entry01() {   // aria-label
    Compose {
        Variant("Replace the name")
        IconButton(onClick = {}, modifier = Modifier.clearAndSetSemantics { contentDescription = "Search"; role = Role.Button }) { Text("🔍") }
        Variant("Icon with a description")
        IconButton(onClick = {}) { Icon(Icons.Default.Search, contentDescription = "Search") }
    }
    Views {
        AndroidView(factory = { ctx -> android.widget.ImageButton(ctx).apply { setImageResource(android.R.drawable.ic_menu_search); contentDescription = "Search" } })
    }
}

@Composable fun Entry02() {   // aria-labelledby
    var postcode by remember { mutableStateOf("") }
    Compose {
        TextField(value = postcode, onValueChange = { postcode = it }, label = { Text("Postcode") })
    }
    Views {
        AndroidView(modifier = Modifier.fillMaxWidth(), factory = { ctx ->
            LinearLayout(ctx).apply {
                val edit = EditText(ctx).apply { id = View.generateViewId(); minWidth = 400 }
                addView(TextView(ctx).apply { text = "Postcode"; labelFor = edit.id })
                addView(edit)
            }
        })
    }
}

@Composable fun Entry03() {   // aria-describedby
    Compose {
        Button(onClick = {}, modifier = Modifier.clearAndSetSemantics { contentDescription = "Open report, opens in a new window"; role = Role.Button }) { Text("Open report") }
    }
    Views {
        AndroidView(factory = { ctx -> viewsButton(ctx, "Open report").apply { contentDescription = "Open report, opens in a new window" } })
    }
}

@Composable fun Entry04() {   // aria-hidden
    Compose {
        Row { Text("★", Modifier.semantics { hideFromAccessibility() }); Text(" Featured item") }
    }
    Views {
        AndroidView(factory = { ctx -> TextView(ctx).apply { text = "★"; importantForAccessibility = View.IMPORTANT_FOR_ACCESSIBILITY_NO } })
    }
}

@Composable fun Entry05() {   // aria-expanded
    var expanded by remember { mutableStateOf(false) }
    var expanded2 by remember { mutableStateOf(false) }
    Compose {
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
    Views {
        Variant("Add the expand and collapse actions")
        AndroidView(factory = { ctx -> expandableViews(ctx, "Show details", announce = false) })
        Variant("Also announce the change")
        AndroidView(factory = { ctx -> expandableViews(ctx, "Show details", announce = true) })
    }
}

@Composable fun Entry06() {   // aria-checked
    var agreed by remember { mutableStateOf(true) }
    Compose {
        Row(Modifier.toggleable(value = agreed, role = Role.Checkbox, onValueChange = { agreed = it })
            .semantics { stateDescription = if (agreed) "ticked" else "not ticked" }, verticalAlignment = Alignment.CenterVertically) {
            Checkbox(checked = agreed, onCheckedChange = null); Text("Agree to terms")
        }
        Row(Modifier.triStateToggleable(state = ToggleableState.Indeterminate, role = Role.Checkbox, onClick = {}), verticalAlignment = Alignment.CenterVertically) {
            TriStateCheckbox(state = ToggleableState.Indeterminate, onClick = null); Text("Select all")
        }
    }
    Views {
        Variant("Custom view")
        AndroidView(factory = { ctx -> TextView(ctx).apply {
            var checked = true
            text = "Agree to terms"; isClickable = true; isFocusable = true; textSize = 18f
            ViewCompat.setAccessibilityDelegate(this, object : AccessibilityDelegateCompat() {
                override fun onInitializeAccessibilityNodeInfo(host: View, info: AccessibilityNodeInfoCompat) {
                    super.onInitializeAccessibilityNodeInfo(host, info); info.className = "android.widget.CheckBox"; info.isCheckable = true; info.isChecked = checked
                }
                override fun onInitializeAccessibilityEvent(host: View, event: android.view.accessibility.AccessibilityEvent) { super.onInitializeAccessibilityEvent(host, event); event.className = "android.widget.CheckBox"; event.isChecked = checked }
            })
            setOnClickListener { checked = !checked; ViewCompat.setStateDescription(this, if (checked) "ticked" else "not ticked"); sendAccessibilityEvent(android.view.accessibility.AccessibilityEvent.TYPE_VIEW_CLICKED) }
        } })
    }
}

@Composable fun Entry07() {   // aria-selected
    var inbox by remember { mutableIntStateOf(0) }
    Compose {
        Row(Modifier.selectableGroup()) {
            listOf("Inbox", "Sent").forEachIndexed { i, t ->
                Text(t, Modifier.padding(8.dp).selectable(selected = inbox == i, role = Role.Tab, onClick = { inbox = i }).background(if (inbox == i) Color(0x3336A0FF) else Color.Transparent))
            }
        }
    }
    Views {
        AndroidView(factory = { ctx -> viewsButton(ctx, "Inbox") { b -> b.isSelected = !b.isSelected }.apply { isSelected = true } })
    }
}

@Composable fun Entry08() {   // aria-pressed
    var bold by remember { mutableStateOf(true) }
    Compose {
        Row(Modifier.toggleable(value = bold, role = Role.Switch, onValueChange = { bold = it }), verticalAlignment = Alignment.CenterVertically) {
            Text("B", style = MaterialTheme.typography.titleLarge, modifier = Modifier.padding(8.dp)); Text("Bold")
        }
    }
    Views {
        AndroidView(factory = { ctx -> android.widget.ToggleButton(ctx).apply { textOn = "Bold on"; textOff = "Bold off"; isChecked = true } })
    }
}

@Composable fun Entry09() {   // aria-disabled
    Compose { Button(onClick = {}, enabled = false) { Text("Submit") } }
    Views { AndroidView(factory = { ctx -> viewsButton(ctx, "Submit").apply { isEnabled = false } }) }
}

@Composable fun Entry10() {   // aria-current
    Compose {
        Row { listOf("Home", "Orders", "Account").forEachIndexed { i, t -> Text(t, Modifier.padding(8.dp).semantics { role = Role.Button; selected = i == 0 }) } }
    }
    Views { NoComponent("Android Views") }
}

@Composable fun Entry11() {   // aria-busy
    var loading by remember { mutableStateOf("Not started") }
    Compose {
        Button(onClick = { loading = "Loading results"; }) { Text("Load results") }
        Text(loading, Modifier.semantics { liveRegion = LiveRegionMode.Polite; contentDescription = loading })
        LaunchedEffect(loading) { if (loading == "Loading results") { kotlinx.coroutines.delay(2000); loading = "3 results loaded" } }
    }
    Views { NoComponent("Android Views") }
}

@Composable fun Entry12() {   // aria-invalid + aria-errormessage
    var email by remember { mutableStateOf("craig@") }
    var showError by remember { mutableStateOf(false) }
    Compose {
        TextField(value = email, onValueChange = { email = it; showError = false }, label = { Text("Email") }, isError = showError,
            supportingText = { if (showError) Text("Enter an email address in the correct format") },
            modifier = Modifier.semantics { if (showError) error("Enter an email address in the correct format") })
        Button(onClick = { showError = !email.contains("@") || email.endsWith("@") }) { Text("Validate") }
    }
    Views {
        AndroidView(factory = { ctx -> EditText(ctx).apply {
            setText("craig@"); hint = "Email"; error = "Enter an email address in the correct format"
            nodeInfo { it.isContentInvalid = true; it.error = "Enter an email address in the correct format" }
        } })
    }
}

@Composable fun Entry13() {   // aria-live
    var basket by remember { mutableIntStateOf(0) }
    Compose {
        Button(onClick = { basket++ }) { Text("Add item") }
        Text("$basket items in basket", Modifier.semantics { liveRegion = LiveRegionMode.Polite; contentDescription = "$basket items in basket" })
    }
    Views {
        AndroidView(factory = { ctx -> LinearLayout(ctx).apply {
            orientation = LinearLayout.VERTICAL
            var n = 0
            val live = TextView(ctx).apply { text = "0 items in basket"; ViewCompat.setAccessibilityLiveRegion(this, ViewCompat.ACCESSIBILITY_LIVE_REGION_POLITE) }
            addView(viewsButton(ctx, "Add item") { n++; live.text = "$n items in basket" }); addView(live)
        } })
    }
}

@Composable fun Entry14() {   // aria-modal
    var showModal by remember { mutableStateOf(false) }
    Compose {
        Button(onClick = { showModal = true }) { Text("Delete item") }
        if (showModal) AlertDialog(onDismissRequest = { showModal = false }, title = { Text("Delete this item?") }, text = { Text("This cannot be undone.") },
            confirmButton = { TextButton(onClick = { showModal = false }) { Text("Delete") } }, dismissButton = { TextButton(onClick = { showModal = false }) { Text("Cancel") } })
    }
    Views {
        AndroidView(factory = { ctx -> viewsButton(ctx, "Delete item") { b ->
            ViewsAlertDialog.Builder(b.context).setTitle("Delete this item?").setMessage("This cannot be undone.").setPositiveButton("Delete", null).setNegativeButton("Cancel", null).show()
        } })
    }
}

@Composable fun Entry15() {   // aria-valuenow / valuemin / valuemax / valuetext
    var volume by remember { mutableIntStateOf(40) }
    Compose {
        Box(Modifier.fillMaxWidth().height(12.dp).background(Color.LightGray)
            .progressSemantics(volume.toFloat(), 0f..100f)
            .semantics { contentDescription = "Volume"; stateDescription = "$volume percent"; setProgress { volume = it.toInt(); true } }) {
            Box(Modifier.fillMaxWidth(volume / 100f).height(12.dp).background(Color.Blue))
        }
    }
    Views {
        AndroidView(factory = { ctx -> SeekBar(ctx).apply { max = 100; progress = 40; contentDescription = "Volume" } })
    }
}

@Composable fun Entry16() {   // aria-haspopup
    var menuOpen by remember { mutableStateOf(false) }
    Compose {
        Box {
            Button(onClick = { menuOpen = true }, modifier = Modifier.semantics { role = Role.DropdownList }) { Text("Options") }
            DropdownMenu(expanded = menuOpen, onDismissRequest = { menuOpen = false }) { DropdownMenuItem(text = { Text("Rename") }, onClick = { menuOpen = false }); DropdownMenuItem(text = { Text("Delete") }, onClick = { menuOpen = false }) }
        }
    }
    Views {
        AndroidView(factory = { ctx -> viewsButton(ctx, "Options", info = { it.className = "android.widget.Spinner" }) { b ->
            PopupMenu(b.context, b).apply { menu.add("Rename"); menu.add("Delete") }.show()
        } })
    }
}

@Composable fun Entry17() {   // aria-level
    Compose { Text("Delivery", style = MaterialTheme.typography.titleLarge, modifier = Modifier.semantics { heading() }) }
    Views { AndroidView(factory = { ctx -> TextView(ctx).apply { text = "Returns"; textSize = 20f; ViewCompat.setAccessibilityHeading(this, true) } }) }
}

@Composable fun Entry18() {   // aria-posinset / aria-setsize
    Compose {
        Column(Modifier.semantics { collectionInfo = CollectionInfo(rowCount = 3, columnCount = 1) }) {
            listOf("Apples", "Pears", "Plums").forEachIndexed { i, t -> Text(t, Modifier.semantics { collectionItemInfo = CollectionItemInfo(i, 1, 0, 1) }) }
        }
    }
    Views {
        AndroidView(factory = { ctx -> LinearLayout(ctx).apply {
            orientation = LinearLayout.VERTICAL
            nodeInfo { it.setCollectionInfo(CollectionInfoCompat.obtain(3, 1, false)) }
            listOf("Apples", "Pears", "Plums").forEachIndexed { i, t -> addView(TextView(ctx).apply { text = t; isFocusable = true; nodeInfo { it.setCollectionItemInfo(CollectionItemInfoCompat.obtain(i, 1, 0, 1, false)) } }) }
        } })
    }
}

@Composable fun Entry19() {   // aria-required
    var name by remember { mutableStateOf("") }
    Compose { TextField(value = name, onValueChange = { name = it }, label = { Text("Name (required)") }) }
    Views { AndroidView(factory = { ctx -> EditText(ctx).apply { hint = "Name (required)" } }) }
}

@Composable fun Entry20() {   // aria-roledescription
    Compose { Text("Welcome to the tour", Modifier.semantics { contentDescription = "Welcome to the tour, slide" }) }
    Views { AndroidView(factory = { ctx -> TextView(ctx).apply { text = "Welcome to the tour"; isFocusable = true; nodeInfo { it.roleDescription = "Slide" } } }) }
}

@Composable fun Entry21() {   // aria-controls / aria-owns / aria-flowto
    var showFilters by remember { mutableStateOf(false) }
    Compose {
        Column(Modifier.semantics { isTraversalGroup = true }) {
            Button(onClick = { showFilters = !showFilters }, modifier = Modifier.semantics { traversalIndex = 0f }) { Text("Toggle filters") }
            if (showFilters) Text("Filter panel content", Modifier.semantics { traversalIndex = 1f })
        }
    }
    Views {
        AndroidView(modifier = Modifier.fillMaxWidth(), factory = { ctx -> LinearLayout(ctx).apply {
            orientation = LinearLayout.VERTICAL
            val panel = TextView(ctx).apply { id = View.generateViewId(); text = "Filter panel content"; visibility = View.GONE }
            val button = viewsButton(ctx, "Toggle filters") { panel.visibility = if (panel.visibility == View.GONE) View.VISIBLE else View.GONE }.apply { id = View.generateViewId() }
            panel.accessibilityTraversalAfter = button.id
            addView(button); addView(panel)
        } })
    }
}

// ---- Roles -------------------------------------------------------------------------------------

@Composable fun Entry22() {   // button
    Compose {
        Variant("Button")
        Button(onClick = {}) { Text("Save") }
        Variant("The button role")
        Text("Save", Modifier.clickable(role = Role.Button) {}.padding(8.dp))
    }
    Views { AndroidView(factory = { ctx -> viewsButton(ctx, "Save") }) }
}

@Composable fun Entry23() {   // link
    Compose {
        Variant("Inline links with LinkAnnotation")
        Text(buildAnnotatedString {
            append("Read the ")
            withLink(LinkAnnotation.Url("https://example.com", TextLinkStyles(SpanStyle(color = Color.Blue, textDecoration = TextDecoration.Underline)))) { append("delivery policy") }
            append(".")
        })
        Variant("Standalone link")
        Button(onClick = {}) { Text("Delivery policy") }
    }
    Views {
        Variant("Inline links with URLSpan")
        AndroidView(factory = { ctx -> TextView(ctx).apply { text = android.text.Html.fromHtml("Read the <a href=\"https://example.com\">delivery policy</a>.", 0); movementMethod = android.text.method.LinkMovementMethod.getInstance() } })
        Variant("Standalone link")
        AndroidView(factory = { ctx -> viewsButton(ctx, "Delivery policy", info = { it.roleDescription = "Link" }) })
    }
}

@Composable fun Entry24() {   // checkbox
    var updates by remember { mutableStateOf(true) }
    Compose {
        Row(Modifier.toggleable(value = updates, role = Role.Checkbox, onValueChange = { updates = it })
            .semantics { stateDescription = if (updates) "ticked" else "not ticked" }, verticalAlignment = Alignment.CenterVertically) { Checkbox(checked = updates, onCheckedChange = null); Text("Send me updates") }
    }
    Views { AndroidView(factory = { ctx -> CheckBox(ctx).apply { text = "Send me updates"; isChecked = true } }) }
}

@Composable fun Entry25() {   // radio / radiogroup
    var speed by remember { mutableStateOf("Standard") }
    Compose {
        Column(Modifier.selectableGroup()) {
            listOf("Standard", "Express").forEach { s ->
                Row(Modifier.selectable(selected = speed == s, role = Role.RadioButton, onClick = { speed = s }), verticalAlignment = Alignment.CenterVertically) { RadioButton(selected = speed == s, onClick = null); Text(s) }
            }
        }
    }
    Views {
        AndroidView(factory = { ctx -> android.widget.RadioGroup(ctx).apply {
            addView(android.widget.RadioButton(ctx).apply { text = "Standard"; isChecked = true }); addView(android.widget.RadioButton(ctx).apply { text = "Express" })
        } })
    }
}

@Composable fun Entry26() {   // switch
    var notify by remember { mutableStateOf(true) }
    Compose {
        Row(Modifier.toggleable(value = notify, role = Role.Switch, onValueChange = { notify = it }), verticalAlignment = Alignment.CenterVertically) { Switch(checked = notify, onCheckedChange = null); Text("Notifications") }
    }
    Views { AndroidView(factory = { ctx -> Switch(ctx).apply { text = "Notifications"; isChecked = true } }) }
}

@Composable fun Entry27() {   // textbox / searchbox
    var town by remember { mutableStateOf("") }
    var query by remember { mutableStateOf("") }
    Compose {
        TextField(value = town, onValueChange = { town = it }, label = { Text("Town") })
        TextField(value = query, onValueChange = { query = it }, label = { Text("Search") })
    }
    Views {
        AndroidView(factory = { ctx -> EditText(ctx).apply { hint = "Town" } })
        AndroidView(factory = { ctx -> EditText(ctx).apply { hint = "Search" } })
    }
}

@Composable fun Entry28() {   // combobox / listbox / option
    var countryOpen by remember { mutableStateOf(false) }
    var country by remember { mutableStateOf("United Kingdom") }
    Compose {
        ExposedDropdownMenuBox(expanded = countryOpen, onExpandedChange = { countryOpen = it }) {
            TextField(value = country, onValueChange = {}, readOnly = true, label = { Text("Country") }, modifier = Modifier.menuAnchor(MenuAnchorType.PrimaryNotEditable))
            ExposedDropdownMenu(expanded = countryOpen, onDismissRequest = { countryOpen = false }) {
                listOf("United Kingdom", "Ireland", "France").forEach { c -> DropdownMenuItem(text = { Text(c) }, onClick = { country = c; countryOpen = false }) }
            }
        }
    }
    Views {
        AndroidView(factory = { ctx -> android.widget.Spinner(ctx).apply {
            adapter = android.widget.ArrayAdapter(ctx, android.R.layout.simple_spinner_dropdown_item, listOf("United Kingdom", "Ireland", "France")); contentDescription = "Country"
        } })
    }
}

@Composable fun Entry29() {   // slider
    var brightness by remember { mutableFloatStateOf(60f) }
    Compose { Slider(value = brightness, onValueChange = { brightness = it }, valueRange = 0f..100f, modifier = Modifier.semantics { contentDescription = "Brightness" }) }
    Views { AndroidView(factory = { ctx -> SeekBar(ctx).apply { max = 100; progress = 60; contentDescription = "Brightness" } }) }
}

@Composable fun Entry30() {   // spinbutton
    var quantity by remember { mutableIntStateOf(2) }
    Compose {
        Row(verticalAlignment = Alignment.CenterVertically, modifier = Modifier.semantics { contentDescription = "Quantity"; stateDescription = "$quantity"; setProgress { quantity = it.toInt(); true } }.progressSemantics(quantity.toFloat(), 1f..10f, 8)) {
            IconButton(onClick = { if (quantity > 1) quantity-- }) { Text("-") }; Text("$quantity"); IconButton(onClick = { if (quantity < 10) quantity++ }) { Text("+") }
        }
    }
    Views { AndroidView(factory = { ctx -> NumberPicker(ctx).apply { minValue = 1; maxValue = 10; value = 2; contentDescription = "Quantity" } }) }
}

@Composable fun Entry31() {   // progressbar
    Compose {
        LinearProgressIndicator(progress = { 0.7f }, modifier = Modifier.fillMaxWidth().semantics { contentDescription = "Upload" })
        LinearProgressIndicator(modifier = Modifier.fillMaxWidth().semantics { contentDescription = "Working" })
    }
    Views { AndroidView(factory = { ctx -> ProgressBar(ctx, null, android.R.attr.progressBarStyleHorizontal).apply { max = 100; progress = 70; contentDescription = "Upload" } }) }
}

@Composable fun Entry32() {   // heading
    Compose { Text("Your basket", style = MaterialTheme.typography.titleMedium, modifier = Modifier.semantics { heading() }) }
    Views { AndroidView(factory = { ctx -> TextView(ctx).apply { text = "Your basket"; textSize = 18f; ViewCompat.setAccessibilityHeading(this, true) } }) }
}

@Composable fun Entry33() {   // img
    Compose {
        Image(painter = androidx.compose.ui.res.painterResource(android.R.drawable.ic_menu_gallery), contentDescription = "A red bicycle leaning on a wall")
        Row { Image(painter = androidx.compose.ui.res.painterResource(android.R.drawable.ic_menu_gallery), contentDescription = null); Text(" Decorative image before this text") }
    }
    Views { AndroidView(factory = { ctx -> ImageView(ctx).apply { setImageResource(android.R.drawable.ic_menu_gallery); contentDescription = "A red bicycle leaning on a wall" } }) }
}

@Composable fun Entry34() {   // list / listitem
    Compose {
        Column(Modifier.semantics { collectionInfo = CollectionInfo(3, 1) }) { listOf("Apples", "Pears", "Plums").forEachIndexed { i, t -> Text(t, Modifier.semantics { collectionItemInfo = CollectionItemInfo(i, 1, 0, 1) }) } }
    }
    Views {
        AndroidView(modifier = Modifier.fillMaxWidth().height(160.dp), factory = { ctx -> android.widget.ListView(ctx).apply {
            adapter = android.widget.ArrayAdapter(ctx, android.R.layout.simple_list_item_1, listOf("Apples", "Pears", "Plums"))
        } })
    }
}

@Composable fun Entry35() {   // table / grid / row / cell
    val rows = listOf(listOf("Item", "Price"), listOf("Apples", "£1.20"), listOf("Pears", "£1.50"))
    Compose {
        Column(Modifier.semantics { collectionInfo = CollectionInfo(3, 2); contentDescription = "Prices" }) {
            rows.forEachIndexed { r, row -> Row { row.forEachIndexed { c, cell -> Text(cell, Modifier.width(120.dp).semantics { collectionItemInfo = CollectionItemInfo(r, 1, c, 1) }) } } }
        }
    }
    Views {
        AndroidView(factory = { ctx -> LinearLayout(ctx).apply {
            orientation = LinearLayout.VERTICAL; contentDescription = "Prices"
            nodeInfo { it.className = "android.widget.GridView"; it.setCollectionInfo(CollectionInfoCompat.obtain(3, 2, false)) }
            rows.forEachIndexed { r, row -> addView(LinearLayout(ctx).apply { row.forEachIndexed { c, cell -> addView(TextView(ctx).apply { text = cell; minWidth = 300; isFocusable = true; nodeInfo { it.setCollectionItemInfo(CollectionItemInfoCompat.obtain(r, 1, c, 1, r == 0)) } }) } }) }
        } })
    }
}

@Composable fun Entry36() {   // tablist / tab / tabpanel
    var tab by remember { mutableIntStateOf(0) }
    Compose {
        TabRow(selectedTabIndex = tab) { listOf("Summary", "Items").forEachIndexed { i, t -> Tab(selected = tab == i, onClick = { tab = i }, text = { Text(t) }) } }
        Text(if (tab == 0) "Two items, £2.70" else "Apples, Pears")
    }
    Views {
        AndroidView(modifier = Modifier.fillMaxWidth(), factory = { ctx ->
            com.google.android.material.tabs.TabLayout(android.view.ContextThemeWrapper(ctx, com.google.android.material.R.style.Theme_MaterialComponents_Light)).apply {
                addTab(newTab().setText("Summary")); addTab(newTab().setText("Items"))
            }
        })
    }
}

@Composable fun Entry37() {   // menu / menuitem
    var editOpen by remember { mutableStateOf(false) }
    Compose {
        Box {
            Button(onClick = { editOpen = true }, modifier = Modifier.semantics { role = Role.DropdownList }) { Text("Edit") }
            DropdownMenu(expanded = editOpen, onDismissRequest = { editOpen = false }) { listOf("Cut", "Copy", "Paste").forEach { DropdownMenuItem(text = { Text(it) }, onClick = { editOpen = false }) } }
        }
    }
    Views {
        AndroidView(factory = { ctx -> viewsButton(ctx, "Edit") { b -> PopupMenu(b.context, b).apply { menu.add("Cut"); menu.add("Copy"); menu.add("Paste") }.show() } })
    }
}

@Composable fun Entry38() {   // dialog / alertdialog
    var showDialog by remember { mutableStateOf(false) }
    var showAlert by remember { mutableStateOf(false) }
    Compose {
        Row { Button(onClick = { showDialog = true }) { Text("Open dialog") }; Spacer(Modifier.width(8.dp)); Button(onClick = { showAlert = true }) { Text("Open alert dialog") } }
        if (showDialog) Dialog(onDismissRequest = { showDialog = false }) {
            Surface { Column(Modifier.padding(16.dp)) { Text("Edit name", style = MaterialTheme.typography.titleMedium, modifier = Modifier.semantics { heading() }); Button(onClick = { showDialog = false }) { Text("Done") } } }
        }
        if (showAlert) AlertDialog(onDismissRequest = { showAlert = false }, title = { Text("Discard changes?") }, confirmButton = { TextButton(onClick = { showAlert = false }) { Text("Discard") } }, dismissButton = { TextButton(onClick = { showAlert = false }) { Text("Keep") } })
    }
    Views {
        AndroidView(factory = { ctx -> viewsButton(ctx, "Open dialog") { b -> ViewsAlertDialog.Builder(b.context).setTitle("Edit name").setPositiveButton("Done", null).show() } })
    }
}

@Composable fun Entry39() {   // alert / status
    var status by remember { mutableStateOf("") }
    var alert by remember { mutableStateOf("") }
    Compose {
        Row { Button(onClick = { status = "Saved at ${System.currentTimeMillis() % 100000}" }) { Text("Save draft") }; Spacer(Modifier.width(8.dp)); Button(onClick = { alert = "Connection lost" }) { Text("Break connection") } }
        Text(status, Modifier.semantics { liveRegion = LiveRegionMode.Polite; contentDescription = status })
        Text(alert, Modifier.semantics { liveRegion = LiveRegionMode.Assertive; contentDescription = alert })
    }
    Views {
        AndroidView(factory = { ctx -> LinearLayout(ctx).apply {
            orientation = LinearLayout.VERTICAL
            val st = TextView(ctx).apply { ViewCompat.setAccessibilityLiveRegion(this, ViewCompat.ACCESSIBILITY_LIVE_REGION_POLITE) }
            val al = TextView(ctx).apply { ViewCompat.setAccessibilityLiveRegion(this, ViewCompat.ACCESSIBILITY_LIVE_REGION_ASSERTIVE) }
            addView(viewsButton(ctx, "Save draft") { st.text = "Saved" }); addView(viewsButton(ctx, "Break connection") { al.text = "Connection lost" }); addView(st); addView(al)
        } })
    }
}

@Composable fun Entry40() {   // tooltip
    Compose {
        TooltipBox(positionProvider = TooltipDefaults.rememberPlainTooltipPositionProvider(), tooltip = { PlainTooltip { Text("Prices include VAT") } }, state = rememberTooltipState()) {
            Button(onClick = {}, modifier = Modifier.semantics { contentDescription = "Info, prices include VAT" }) { Text("Info") }
        }
    }
    Views { AndroidView(factory = { ctx -> viewsButton(ctx, "Info").apply { tooltipText = "Prices include VAT" } }) }
}

@Composable fun Entry41() {   // group / region
    Compose {
        Variant("Keep the children together")
        Row(Modifier.semantics { isTraversalGroup = true; contentDescription = "Delivery options" }) { Button(onClick = {}) { Text("Standard") }; Spacer(Modifier.width(8.dp)); Button(onClick = {}) { Text("Express") } }
        Variant("Merge into one element")
        Row(Modifier.semantics(mergeDescendants = true) {}) { Text("Two items, "); Text("£2.70") }
        Variant("Region")
        Column(Modifier.semantics { paneTitle = "Basket summary" }) { Text("Region with a pane title") }
    }
    Views {
        AndroidView(factory = { ctx -> LinearLayout(ctx).apply { contentDescription = "Delivery options"; addView(viewsButton(ctx, "Standard")); addView(viewsButton(ctx, "Express")) } })
    }
}

@Composable fun Entry42() {   // banner / navigation / main / contentinfo
    Compose { Column(Modifier.semantics { paneTitle = "Navigation" }) { Text("Landmarks have no equivalent; this is a pane title.") } }
    Views { NoComponent("Android Views") }
}

@Composable fun Entry43() {   // separator
    Compose { Text("Before the rule"); HorizontalDivider(); Text("After the rule") }
    Views { NoComponent("Android Views") }
}

@Composable fun Entry44() {   // presentation / none
    Compose {
        Text("▢", Modifier.clearAndSetSemantics {})
        Text("Text after a presentational image")
    }
    Views { AndroidView(factory = { ctx -> TextView(ctx).apply { text = "▢"; importantForAccessibility = View.IMPORTANT_FOR_ACCESSIBILITY_NO } }) }
}
