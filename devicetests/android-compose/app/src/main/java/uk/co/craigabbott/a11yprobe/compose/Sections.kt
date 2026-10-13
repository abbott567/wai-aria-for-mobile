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

// Every section implements the options its entry page recommends, for Jetpack Compose and for
// Android Views (the "(Views)" items), and nothing else. Numbering follows the ratings matrix.

/** A Views button with an optional node-info delegate and click handler. */
private fun viewsButton(ctx: android.content.Context, text: String, info: ((AccessibilityNodeInfoCompat) -> Unit)? = null, onClick: ((Button) -> Unit)? = null) =
    Button(ctx).apply {
        this.text = text
        if (info != null) nodeInfo(info)
        if (onClick != null) setOnClickListener { onClick(this) }
    }

@Composable
fun StatesSections() {
    var expanded by remember { mutableStateOf(false) }
    var expanded2 by remember { mutableStateOf(false) }
    var agreed by remember { mutableStateOf(true) }
    var bold by remember { mutableStateOf(true) }
    var basket by remember { mutableIntStateOf(0) }
    var showModal by remember { mutableStateOf(false) }
    var volume by remember { mutableIntStateOf(40) }
    var email by remember { mutableStateOf("craig@") }
    var showError by remember { mutableStateOf(false) }
    var showFilters by remember { mutableStateOf(false) }
    var menuOpen by remember { mutableStateOf(false) }
    var loading by remember { mutableStateOf("Not started") }
    var postcode by remember { mutableStateOf("") }
    var name by remember { mutableStateOf("") }

    Section("1. aria-label") {
        IconButton(onClick = {}, modifier = Modifier.clearAndSetSemantics { contentDescription = "Search"; role = Role.Button }) { Text("🔍") }
        IconButton(onClick = {}) { Icon(Icons.Default.Search, contentDescription = "Search") }
        AndroidView(factory = { ctx -> android.widget.ImageButton(ctx).apply { setImageResource(android.R.drawable.ic_menu_search); contentDescription = "Search (Views)" } })
    }
    Section("2. aria-labelledby") {
        TextField(value = postcode, onValueChange = { postcode = it }, label = { Text("Postcode") })
        AndroidView(modifier = Modifier.fillMaxWidth(), factory = { ctx ->
            LinearLayout(ctx).apply {
                val edit = EditText(ctx).apply { id = View.generateViewId(); minWidth = 400 }
                addView(TextView(ctx).apply { text = "Postcode (Views)"; labelFor = edit.id })
                addView(edit)
            }
        })
    }
    Section("3. aria-describedby") {
        Button(onClick = {}, modifier = Modifier.clearAndSetSemantics { contentDescription = "Open report, opens in a new window"; role = Role.Button }) { Text("Open report") }
        AndroidView(factory = { ctx -> viewsButton(ctx, "Open report (Views)").apply { contentDescription = "Open report, opens in a new window" } })
    }
    Section("4. aria-hidden") {
        Row { Text("★", Modifier.semantics { hideFromAccessibility() }); Text(" Featured item") }
        AndroidView(factory = { ctx -> TextView(ctx).apply { text = "★ (Views, hidden star)"; importantForAccessibility = View.IMPORTANT_FOR_ACCESSIBILITY_NO } })
    }
    Section("5. aria-expanded") {
        Button(onClick = { expanded = !expanded }, modifier = Modifier.semantics {
            if (expanded) collapse { expanded = false; true } else expand { expanded = true; true }
        }) { Text("Show details") }
        Button(onClick = { expanded2 = !expanded2 }, modifier = Modifier.semantics {
            stateDescription = if (expanded2) "Expanded" else "Collapsed"
            if (expanded2) collapse { expanded2 = false; true } else expand { expanded2 = true; true }
        }) { Text("Show details (announces the change)") }
        if (expanded || expanded2) Text("Delivery takes 3 to 5 days.")
        AndroidView(factory = { ctx -> expandableViews(ctx, "Show details (Views)", announce = false) })
        AndroidView(factory = { ctx -> expandableViews(ctx, "Show details (Views, announces the change)", announce = true) })
    }
    Section("6. aria-checked") {
        Row(Modifier.toggleable(value = agreed, role = Role.Checkbox, onValueChange = { agreed = it })
            .semantics { stateDescription = if (agreed) "ticked" else "not ticked" }, verticalAlignment = Alignment.CenterVertically) {
            Checkbox(checked = agreed, onCheckedChange = null); Text("Agree to terms")
        }
        Row(Modifier.triStateToggleable(state = ToggleableState.Indeterminate, role = Role.Checkbox, onClick = {}), verticalAlignment = Alignment.CenterVertically) {
            TriStateCheckbox(state = ToggleableState.Indeterminate, onClick = null); Text("Select all")
        }
        AndroidView(factory = { ctx -> TextView(ctx).apply {
            var checked = true
            text = "Agree to terms (Views, custom)"; isClickable = true; isFocusable = true; textSize = 18f
            ViewCompat.setAccessibilityDelegate(this, object : AccessibilityDelegateCompat() {
                override fun onInitializeAccessibilityNodeInfo(host: View, info: AccessibilityNodeInfoCompat) {
                    super.onInitializeAccessibilityNodeInfo(host, info); info.className = "android.widget.CheckBox"; info.isCheckable = true; info.isChecked = checked
                }
                override fun onInitializeAccessibilityEvent(host: View, event: android.view.accessibility.AccessibilityEvent) { super.onInitializeAccessibilityEvent(host, event); event.className = "android.widget.CheckBox"; event.isChecked = checked }
            })
            setOnClickListener { checked = !checked; ViewCompat.setStateDescription(this, if (checked) "ticked" else "not ticked"); sendAccessibilityEvent(android.view.accessibility.AccessibilityEvent.TYPE_VIEW_CLICKED) }
        } })
    }
    Section("7. aria-selected") {
        var inbox by remember { mutableIntStateOf(0) }
        Row(Modifier.selectableGroup()) {
            listOf("Inbox", "Sent").forEachIndexed { i, t ->
                Text(t, Modifier.padding(8.dp).selectable(selected = inbox == i, role = Role.Tab, onClick = { inbox = i }).background(if (inbox == i) Color(0x3336A0FF) else Color.Transparent))
            }
        }
        AndroidView(factory = { ctx -> viewsButton(ctx, "Inbox (Views)") { b -> b.isSelected = !b.isSelected }.apply { isSelected = true } })
    }
    Section("8. aria-pressed") {
        Row(Modifier.toggleable(value = bold, role = Role.Switch, onValueChange = { bold = it }), verticalAlignment = Alignment.CenterVertically) {
            Text("B", style = MaterialTheme.typography.titleLarge, modifier = Modifier.padding(8.dp)); Text("Bold")
        }
        AndroidView(factory = { ctx -> android.widget.ToggleButton(ctx).apply { textOn = "Bold on"; textOff = "Bold off"; isChecked = true } })
    }
    Section("9. aria-disabled") {
        Button(onClick = {}, enabled = false) { Text("Submit") }
        AndroidView(factory = { ctx -> viewsButton(ctx, "Submit (Views)").apply { isEnabled = false } })
    }
    Section("10. aria-current") {
        Row { listOf("Home", "Orders", "Account").forEachIndexed { i, t -> Text(t, Modifier.padding(8.dp).semantics { role = Role.Button; selected = i == 0 }) } }
    }
    Section("11. aria-busy") {
        Button(onClick = { loading = "Loading results"; }) { Text("Load results") }
        Text(loading, Modifier.semantics { liveRegion = LiveRegionMode.Polite; contentDescription = loading })
        LaunchedEffect(loading) { if (loading == "Loading results") { kotlinx.coroutines.delay(2000); loading = "3 results loaded" } }
    }
    Section("12. aria-invalid + aria-errormessage") {
        TextField(value = email, onValueChange = { email = it; showError = false }, label = { Text("Email") }, isError = showError,
            supportingText = { if (showError) Text("Enter an email address in the correct format") },
            modifier = Modifier.semantics { if (showError) error("Enter an email address in the correct format") })
        Button(onClick = { showError = !email.contains("@") || email.endsWith("@") }) { Text("Validate") }
        AndroidView(factory = { ctx -> EditText(ctx).apply {
            setText("craig@"); hint = "Email (Views)"; error = "Enter an email address in the correct format"
            nodeInfo { it.isContentInvalid = true; it.error = "Enter an email address in the correct format" }
        } })
    }
    Section("13. aria-live") {
        Button(onClick = { basket++ }) { Text("Add item") }
        Text("$basket items in basket", Modifier.semantics { liveRegion = LiveRegionMode.Polite; contentDescription = "$basket items in basket" })
        AndroidView(factory = { ctx -> LinearLayout(ctx).apply {
            orientation = LinearLayout.VERTICAL
            var n = 0
            val live = TextView(ctx).apply { text = "0 items in basket (Views)"; ViewCompat.setAccessibilityLiveRegion(this, ViewCompat.ACCESSIBILITY_LIVE_REGION_POLITE) }
            addView(viewsButton(ctx, "Add item (Views)") { n++; live.text = "$n items in basket (Views)" }); addView(live)
        } })
    }
    Section("14. aria-modal") {
        Button(onClick = { showModal = true }) { Text("Delete item") }
        if (showModal) AlertDialog(onDismissRequest = { showModal = false }, title = { Text("Delete this item?") }, text = { Text("This cannot be undone.") },
            confirmButton = { TextButton(onClick = { showModal = false }) { Text("Delete") } }, dismissButton = { TextButton(onClick = { showModal = false }) { Text("Cancel") } })
        AndroidView(factory = { ctx -> viewsButton(ctx, "Delete item (Views)") { b ->
            ViewsAlertDialog.Builder(b.context).setTitle("Delete this item?").setMessage("This cannot be undone.").setPositiveButton("Delete", null).setNegativeButton("Cancel", null).show()
        } })
    }
    Section("15. aria-valuenow / valuemin / valuemax / valuetext") {
        Box(Modifier.fillMaxWidth().height(12.dp).background(Color.LightGray)
            .progressSemantics(volume.toFloat(), 0f..100f)
            .semantics { contentDescription = "Volume"; stateDescription = "$volume percent"; setProgress { volume = it.toInt(); true } }) {
            Box(Modifier.fillMaxWidth(volume / 100f).height(12.dp).background(Color.Blue))
        }
        AndroidView(factory = { ctx -> SeekBar(ctx).apply { max = 100; progress = 40; contentDescription = "Volume (Views)" } })
    }
    Section("16. aria-haspopup") {
        Box {
            Button(onClick = { menuOpen = true }, modifier = Modifier.semantics { role = Role.DropdownList }) { Text("Options") }
            DropdownMenu(expanded = menuOpen, onDismissRequest = { menuOpen = false }) { DropdownMenuItem(text = { Text("Rename") }, onClick = { menuOpen = false }); DropdownMenuItem(text = { Text("Delete") }, onClick = { menuOpen = false }) }
        }
        AndroidView(factory = { ctx -> viewsButton(ctx, "Options (Views)", info = { it.className = "android.widget.Spinner" }) { b ->
            PopupMenu(b.context, b).apply { menu.add("Rename"); menu.add("Delete") }.show()
        } })
    }
    Section("17. aria-level") {
        Text("Delivery", style = MaterialTheme.typography.titleLarge, modifier = Modifier.semantics { heading() })
        AndroidView(factory = { ctx -> TextView(ctx).apply { text = "Returns (Views)"; textSize = 20f; ViewCompat.setAccessibilityHeading(this, true) } })
    }
    Section("18. aria-posinset / aria-setsize") {
        Column(Modifier.semantics { collectionInfo = CollectionInfo(rowCount = 3, columnCount = 1) }) {
            listOf("Apples", "Pears", "Plums").forEachIndexed { i, t -> Text(t, Modifier.semantics { collectionItemInfo = CollectionItemInfo(i, 1, 0, 1) }) }
        }
        AndroidView(factory = { ctx -> LinearLayout(ctx).apply {
            orientation = LinearLayout.VERTICAL
            nodeInfo { it.setCollectionInfo(CollectionInfoCompat.obtain(3, 1, false)) }
            listOf("Apples", "Pears", "Plums").forEachIndexed { i, t -> addView(TextView(ctx).apply { text = "$t (Views)"; isFocusable = true; nodeInfo { it.setCollectionItemInfo(CollectionItemInfoCompat.obtain(i, 1, 0, 1, false)) } }) }
        } })
    }
    Section("19. aria-required") {
        TextField(value = name, onValueChange = { name = it }, label = { Text("Name (required)") })
        AndroidView(factory = { ctx -> EditText(ctx).apply { hint = "Name (required) (Views)" } })
    }
    Section("20. aria-roledescription") {
        Text("Welcome to the tour", Modifier.semantics { contentDescription = "Welcome to the tour, slide" })
        AndroidView(factory = { ctx -> TextView(ctx).apply { text = "Welcome to the tour (Views)"; isFocusable = true; nodeInfo { it.roleDescription = "Slide" } } })
    }
    Section("21. aria-controls / aria-owns / aria-flowto") {
        Column(Modifier.semantics { isTraversalGroup = true }) {
            Button(onClick = { showFilters = !showFilters }, modifier = Modifier.semantics { traversalIndex = 0f }) { Text("Toggle filters") }
            if (showFilters) Text("Filter panel content", Modifier.semantics { traversalIndex = 1f })
        }
        AndroidView(modifier = Modifier.fillMaxWidth(), factory = { ctx -> LinearLayout(ctx).apply {
            orientation = LinearLayout.VERTICAL
            val panel = TextView(ctx).apply { id = View.generateViewId(); text = "Filter panel content (Views)"; visibility = View.GONE }
            val button = viewsButton(ctx, "Toggle filters (Views)") { panel.visibility = if (panel.visibility == View.GONE) View.VISIBLE else View.GONE }.apply { id = View.generateViewId() }
            panel.accessibilityTraversalAfter = button.id
            addView(button); addView(panel)
        } })
    }
}

/** A Views disclosure button: expand and collapse actions handled in performAccessibilityAction, optionally with a state description. */
private fun expandableViews(ctx: android.content.Context, label: String, announce: Boolean): View = LinearLayout(ctx).apply {
    orientation = LinearLayout.VERTICAL
    val panel = TextView(ctx).apply { text = "Delivery takes 3 to 5 days (Views)."; visibility = View.GONE }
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

@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun RolesSections() {
    var updates by remember { mutableStateOf(true) }
    var speed by remember { mutableStateOf("Standard") }
    var notify by remember { mutableStateOf(true) }
    var town by remember { mutableStateOf("") }
    var query by remember { mutableStateOf("") }
    var countryOpen by remember { mutableStateOf(false) }
    var country by remember { mutableStateOf("United Kingdom") }
    var brightness by remember { mutableFloatStateOf(60f) }
    var quantity by remember { mutableIntStateOf(2) }
    var tab by remember { mutableIntStateOf(0) }
    var showDialog by remember { mutableStateOf(false) }
    var showAlert by remember { mutableStateOf(false) }
    var status by remember { mutableStateOf("") }
    var alert by remember { mutableStateOf("") }
    var editOpen by remember { mutableStateOf(false) }

    Section("22. button") {
        Button(onClick = {}) { Text("Save") }
        Text("Save (custom)", Modifier.clickable(role = Role.Button) {}.padding(8.dp))
        AndroidView(factory = { ctx -> viewsButton(ctx, "Save (Views)") })
    }
    Section("23. link") {
        Text(buildAnnotatedString {
            append("Read the ")
            withLink(LinkAnnotation.Url("https://example.com", TextLinkStyles(SpanStyle(color = Color.Blue, textDecoration = TextDecoration.Underline)))) { append("delivery policy") }
            append(".")
        })
        Button(onClick = {}) { Text("Delivery policy") }
        AndroidView(factory = { ctx -> TextView(ctx).apply { text = android.text.Html.fromHtml("Read the <a href=\"https://example.com\">delivery policy</a> (Views).", 0); movementMethod = android.text.method.LinkMovementMethod.getInstance() } })
        AndroidView(factory = { ctx -> viewsButton(ctx, "Delivery policy (Views)", info = { it.roleDescription = "Link" }) })
    }
    Section("24. checkbox") {
        Row(Modifier.toggleable(value = updates, role = Role.Checkbox, onValueChange = { updates = it })
            .semantics { stateDescription = if (updates) "ticked" else "not ticked" }, verticalAlignment = Alignment.CenterVertically) { Checkbox(checked = updates, onCheckedChange = null); Text("Send me updates") }
        AndroidView(factory = { ctx -> CheckBox(ctx).apply { text = "Send me updates (Views)"; isChecked = true } })
    }
    Section("25. radio / radiogroup") {
        Column(Modifier.selectableGroup()) {
            listOf("Standard", "Express").forEach { s ->
                Row(Modifier.selectable(selected = speed == s, role = Role.RadioButton, onClick = { speed = s }), verticalAlignment = Alignment.CenterVertically) { RadioButton(selected = speed == s, onClick = null); Text(s) }
            }
        }
        AndroidView(factory = { ctx -> android.widget.RadioGroup(ctx).apply {
            addView(android.widget.RadioButton(ctx).apply { text = "Standard (Views)"; isChecked = true }); addView(android.widget.RadioButton(ctx).apply { text = "Express (Views)" })
        } })
    }
    Section("26. switch") {
        Row(Modifier.toggleable(value = notify, role = Role.Switch, onValueChange = { notify = it }), verticalAlignment = Alignment.CenterVertically) { Switch(checked = notify, onCheckedChange = null); Text("Notifications") }
        AndroidView(factory = { ctx -> Switch(ctx).apply { text = "Notifications (Views)"; isChecked = true } })
    }
    Section("27. textbox / searchbox") {
        TextField(value = town, onValueChange = { town = it }, label = { Text("Town") })
        TextField(value = query, onValueChange = { query = it }, label = { Text("Search") })
        AndroidView(factory = { ctx -> EditText(ctx).apply { hint = "Town (Views)" } })
        AndroidView(factory = { ctx -> EditText(ctx).apply { hint = "Search (Views)" } })
    }
    Section("28. combobox / listbox / option") {
        ExposedDropdownMenuBox(expanded = countryOpen, onExpandedChange = { countryOpen = it }) {
            TextField(value = country, onValueChange = {}, readOnly = true, label = { Text("Country") }, modifier = Modifier.menuAnchor(MenuAnchorType.PrimaryNotEditable))
            ExposedDropdownMenu(expanded = countryOpen, onDismissRequest = { countryOpen = false }) {
                listOf("United Kingdom", "Ireland", "France").forEach { c -> DropdownMenuItem(text = { Text(c) }, onClick = { country = c; countryOpen = false }) }
            }
        }
        AndroidView(factory = { ctx -> android.widget.Spinner(ctx).apply {
            adapter = android.widget.ArrayAdapter(ctx, android.R.layout.simple_spinner_dropdown_item, listOf("United Kingdom", "Ireland", "France")); contentDescription = "Country (Views)"
        } })
    }
    Section("29. slider") {
        Slider(value = brightness, onValueChange = { brightness = it }, valueRange = 0f..100f, modifier = Modifier.semantics { contentDescription = "Brightness" })
        AndroidView(factory = { ctx -> SeekBar(ctx).apply { max = 100; progress = 60; contentDescription = "Brightness (Views)" } })
    }
    Section("30. spinbutton") {
        Row(verticalAlignment = Alignment.CenterVertically, modifier = Modifier.semantics { contentDescription = "Quantity"; stateDescription = "$quantity"; setProgress { quantity = it.toInt(); true } }.progressSemantics(quantity.toFloat(), 1f..10f, 8)) {
            IconButton(onClick = { if (quantity > 1) quantity-- }) { Text("-") }; Text("$quantity"); IconButton(onClick = { if (quantity < 10) quantity++ }) { Text("+") }
        }
        AndroidView(factory = { ctx -> NumberPicker(ctx).apply { minValue = 1; maxValue = 10; value = 2; contentDescription = "Quantity (Views)" } })
    }
    Section("31. progressbar") {
        LinearProgressIndicator(progress = { 0.7f }, modifier = Modifier.fillMaxWidth().semantics { contentDescription = "Upload" })
        LinearProgressIndicator(modifier = Modifier.fillMaxWidth().semantics { contentDescription = "Working" })
        AndroidView(factory = { ctx -> ProgressBar(ctx, null, android.R.attr.progressBarStyleHorizontal).apply { max = 100; progress = 70; contentDescription = "Upload (Views)" } })
    }
    Section("32. heading") {
        Text("Your basket", style = MaterialTheme.typography.titleMedium, modifier = Modifier.semantics { heading() })
        AndroidView(factory = { ctx -> TextView(ctx).apply { text = "Your basket (Views)"; textSize = 18f; ViewCompat.setAccessibilityHeading(this, true) } })
    }
    Section("33. img") {
        Image(painter = androidx.compose.ui.res.painterResource(android.R.drawable.ic_menu_gallery), contentDescription = "A red bicycle leaning on a wall")
        Row { Image(painter = androidx.compose.ui.res.painterResource(android.R.drawable.ic_menu_gallery), contentDescription = null); Text(" Decorative image before this text") }
        AndroidView(factory = { ctx -> ImageView(ctx).apply { setImageResource(android.R.drawable.ic_menu_gallery); contentDescription = "A red bicycle leaning on a wall (Views)" } })
    }
    Section("34. list / listitem") {
        Column(Modifier.semantics { collectionInfo = CollectionInfo(3, 1) }) { listOf("Apples", "Pears", "Plums").forEachIndexed { i, t -> Text(t, Modifier.semantics { collectionItemInfo = CollectionItemInfo(i, 1, 0, 1) }) } }
        AndroidView(modifier = Modifier.fillMaxWidth().height(160.dp), factory = { ctx -> android.widget.ListView(ctx).apply {
            adapter = android.widget.ArrayAdapter(ctx, android.R.layout.simple_list_item_1, listOf("Apples (Views)", "Pears (Views)", "Plums (Views)"))
        } })
    }
    Section("35. table / grid / row / cell") {
        val rows = listOf(listOf("Item", "Price"), listOf("Apples", "£1.20"), listOf("Pears", "£1.50"))
        Column(Modifier.semantics { collectionInfo = CollectionInfo(3, 2); contentDescription = "Prices" }) {
            rows.forEachIndexed { r, row -> Row { row.forEachIndexed { c, cell -> Text(cell, Modifier.width(120.dp).semantics { collectionItemInfo = CollectionItemInfo(r, 1, c, 1) }) } } }
        }
        AndroidView(factory = { ctx -> LinearLayout(ctx).apply {
            orientation = LinearLayout.VERTICAL; contentDescription = "Prices (Views)"
            nodeInfo { it.className = "android.widget.GridView"; it.setCollectionInfo(CollectionInfoCompat.obtain(3, 2, false)) }
            rows.forEachIndexed { r, row -> addView(LinearLayout(ctx).apply { row.forEachIndexed { c, cell -> addView(TextView(ctx).apply { text = cell; minWidth = 300; isFocusable = true; nodeInfo { it.setCollectionItemInfo(CollectionItemInfoCompat.obtain(r, 1, c, 1, r == 0)) } }) } }) }
        } })
    }
    Section("36. tablist / tab / tabpanel") {
        TabRow(selectedTabIndex = tab) { listOf("Summary", "Items").forEachIndexed { i, t -> Tab(selected = tab == i, onClick = { tab = i }, text = { Text(t) }) } }
        Text(if (tab == 0) "Two items, £2.70" else "Apples, Pears")
        AndroidView(modifier = Modifier.fillMaxWidth(), factory = { ctx ->
            com.google.android.material.tabs.TabLayout(android.view.ContextThemeWrapper(ctx, com.google.android.material.R.style.Theme_MaterialComponents_Light)).apply {
                addTab(newTab().setText("Summary (Views)")); addTab(newTab().setText("Items (Views)"))
            }
        })
    }
    Section("37. menu / menuitem") {
        Box {
            Button(onClick = { editOpen = true }, modifier = Modifier.semantics { role = Role.DropdownList }) { Text("Edit") }
            DropdownMenu(expanded = editOpen, onDismissRequest = { editOpen = false }) { listOf("Cut", "Copy", "Paste").forEach { DropdownMenuItem(text = { Text(it) }, onClick = { editOpen = false }) } }
        }
        AndroidView(factory = { ctx -> viewsButton(ctx, "Edit (Views)") { b -> PopupMenu(b.context, b).apply { menu.add("Cut"); menu.add("Copy"); menu.add("Paste") }.show() } })
    }
    Section("38. dialog / alertdialog") {
        Row { Button(onClick = { showDialog = true }) { Text("Open dialog") }; Spacer(Modifier.width(8.dp)); Button(onClick = { showAlert = true }) { Text("Open alert dialog") } }
        if (showDialog) Dialog(onDismissRequest = { showDialog = false }) {
            Surface { Column(Modifier.padding(16.dp)) { Text("Edit name", style = MaterialTheme.typography.titleMedium, modifier = Modifier.semantics { heading() }); Button(onClick = { showDialog = false }) { Text("Done") } } }
        }
        if (showAlert) AlertDialog(onDismissRequest = { showAlert = false }, title = { Text("Discard changes?") }, confirmButton = { TextButton(onClick = { showAlert = false }) { Text("Discard") } }, dismissButton = { TextButton(onClick = { showAlert = false }) { Text("Keep") } })
        AndroidView(factory = { ctx -> viewsButton(ctx, "Open dialog (Views)") { b -> ViewsAlertDialog.Builder(b.context).setTitle("Edit name").setPositiveButton("Done", null).show() } })
    }
    Section("39. alert / status") {
        Row { Button(onClick = { status = "Saved at ${System.currentTimeMillis() % 100000}" }) { Text("Save draft") }; Spacer(Modifier.width(8.dp)); Button(onClick = { alert = "Connection lost" }) { Text("Break connection") } }
        Text(status, Modifier.semantics { liveRegion = LiveRegionMode.Polite; contentDescription = status })
        Text(alert, Modifier.semantics { liveRegion = LiveRegionMode.Assertive; contentDescription = alert })
        AndroidView(factory = { ctx -> LinearLayout(ctx).apply {
            orientation = LinearLayout.VERTICAL
            val st = TextView(ctx).apply { ViewCompat.setAccessibilityLiveRegion(this, ViewCompat.ACCESSIBILITY_LIVE_REGION_POLITE) }
            val al = TextView(ctx).apply { ViewCompat.setAccessibilityLiveRegion(this, ViewCompat.ACCESSIBILITY_LIVE_REGION_ASSERTIVE) }
            addView(viewsButton(ctx, "Save draft (Views)") { st.text = "Saved (Views)" }); addView(viewsButton(ctx, "Break connection (Views)") { al.text = "Connection lost (Views)" }); addView(st); addView(al)
        } })
    }
    Section("40. tooltip") {
        TooltipBox(positionProvider = TooltipDefaults.rememberPlainTooltipPositionProvider(), tooltip = { PlainTooltip { Text("Prices include VAT") } }, state = rememberTooltipState()) {
            Button(onClick = {}, modifier = Modifier.semantics { contentDescription = "Info, prices include VAT" }) { Text("Info") }
        }
        AndroidView(factory = { ctx -> viewsButton(ctx, "Info (Views)").apply { tooltipText = "Prices include VAT" } })
    }
    Section("41. group / region") {
        Row(Modifier.semantics { isTraversalGroup = true; contentDescription = "Delivery options" }) { Button(onClick = {}) { Text("Standard") }; Spacer(Modifier.width(8.dp)); Button(onClick = {}) { Text("Express") } }
        Row(Modifier.semantics(mergeDescendants = true) {}) { Text("Two items, "); Text("£2.70") }
        Column(Modifier.semantics { paneTitle = "Basket summary" }) { Text("Region with a pane title") }
        AndroidView(factory = { ctx -> LinearLayout(ctx).apply { contentDescription = "Delivery options (Views)"; addView(viewsButton(ctx, "Standard")); addView(viewsButton(ctx, "Express")) } })
    }
    Section("42. banner / navigation / main / contentinfo") {
        Column(Modifier.semantics { paneTitle = "Navigation" }) { Text("Landmarks have no equivalent; this is a pane title.") }
    }
    Section("43. separator") { Text("Before the rule"); HorizontalDivider(); Text("After the rule") }
    Section("44. presentation / none") {
        Text("▢", Modifier.clearAndSetSemantics {})
        Text("Text after a presentational image")
        AndroidView(factory = { ctx -> TextView(ctx).apply { text = "▢ (Views)"; importantForAccessibility = View.IMPORTANT_FOR_ACCESSIBILITY_NO } })
    }
}
