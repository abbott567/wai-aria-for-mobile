package uk.co.craigabbott.a11yprobe.compose

import android.os.Bundle
import android.view.View
import android.widget.Button
import android.widget.CheckBox
import android.widget.EditText
import android.widget.LinearLayout
import android.widget.ProgressBar
import android.widget.SeekBar
import android.widget.Switch
import android.widget.TextView
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.verticalScroll
import androidx.compose.foundation.progressSemantics
import androidx.compose.foundation.selection.selectable
import androidx.compose.foundation.selection.selectableGroup
import androidx.compose.foundation.selection.toggleable
import androidx.compose.foundation.selection.triStateToggleable
import androidx.compose.foundation.text.ClickableText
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
import androidx.lifecycle.lifecycleScope
import androidx.compose.foundation.gestures.scrollBy
import kotlinx.coroutines.launch
import androidx.core.view.AccessibilityDelegateCompat
import androidx.core.view.ViewCompat
import androidx.core.view.accessibility.AccessibilityNodeInfoCompat
import androidx.core.view.accessibility.AccessibilityNodeInfoCompat.AccessibilityActionCompat
import androidx.core.view.accessibility.AccessibilityNodeInfoCompat.CollectionInfoCompat
import androidx.core.view.accessibility.AccessibilityNodeInfoCompat.CollectionItemInfoCompat
import androidx.core.view.accessibility.AccessibilityNodeInfoCompat.RangeInfoCompat

// One numbered section per entry of the mapping, in ratings-matrix order.
// Each section shows the Jetpack Compose line's API, and the Android Views line's API where it differs.

class MainActivity : ComponentActivity() {
    companion object {
        /** Set by Probe(); the test walker scrolls the page through it so nothing is skipped at a page boundary. */
        var scrollState: androidx.compose.foundation.ScrollState? = null
        const val ACTION_SCROLL = "uk.co.craigabbott.a11yprobe.SCROLL"
    }
    private val scrollReceiver = object : android.content.BroadcastReceiver() {
        override fun onReceive(context: android.content.Context?, intent: android.content.Intent?) {
            val dy = intent?.getIntExtra("dy", 0) ?: 0
            val st = scrollState ?: return
            lifecycleScope.launch { st.scrollBy(dy.toFloat()) }
        }
    }
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        androidx.core.content.ContextCompat.registerReceiver(this, scrollReceiver, android.content.IntentFilter(ACTION_SCROLL), androidx.core.content.ContextCompat.RECEIVER_EXPORTED)
        setContent { MaterialTheme { Surface { Probe() } } }
    }
    override fun onDestroy() { unregisterReceiver(scrollReceiver); super.onDestroy() }
}

@Composable
fun Caption(text: String) = Text(text, style = MaterialTheme.typography.bodySmall, color = Color.Gray)

@Composable
fun Section(title: String, content: @Composable ColumnScope.() -> Unit) {
    Column(Modifier.fillMaxWidth().padding(vertical = 10.dp), verticalArrangement = Arrangement.spacedBy(6.dp)) {
        Text(title, style = MaterialTheme.typography.titleMedium, modifier = Modifier.semantics { heading() })
        content()
    }
    HorizontalDivider()
}

/** Attaches a node-info delegate to a View, for the Android Views lines. */
fun View.nodeInfo(block: (AccessibilityNodeInfoCompat) -> Unit) {
    ViewCompat.setAccessibilityDelegate(this, object : AccessibilityDelegateCompat() {
        override fun onInitializeAccessibilityNodeInfo(host: View, info: AccessibilityNodeInfoCompat) {
            super.onInitializeAccessibilityNodeInfo(host, info); block(info)
        }
    })
}

@Composable
fun Probe() {
    val scroll = rememberScrollState()
    MainActivity.scrollState = scroll
    Column(Modifier.fillMaxSize().verticalScroll(scroll).padding(horizontal = 16.dp)) {
        Text("A11y probe (Compose)", style = MaterialTheme.typography.headlineSmall, modifier = Modifier.padding(vertical = 12.dp).semantics { heading() })
        StatesSections()
        RolesSections()
    }
}

@Composable
fun StatesSections() {
    var expanded by remember { mutableStateOf(false) }
    var agreed by remember { mutableStateOf(true) }
    var pressed by remember { mutableStateOf(true) }
    var basket by remember { mutableIntStateOf(0) }
    var showModal by remember { mutableStateOf(false) }
    var volume by remember { mutableIntStateOf(40) }
    var email by remember { mutableStateOf("craig@") }
    var showFilters by remember { mutableStateOf(false) }
    var menuOpen by remember { mutableStateOf(false) }

    Section("1. aria-label") {
        Caption("semantics { contentDescription } adds to child text; clearAndSetSemantics replaces it")
        Row {
            IconButton(onClick = {}, modifier = Modifier.semantics { contentDescription = "Search" }) { Text("🔍") }
            IconButton(onClick = {}, modifier = Modifier.clearAndSetSemantics { contentDescription = "Search"; role = Role.Button }) { Text("🔍") }
        }
    }
    Section("2. aria-labelledby") {
        Caption("Compose: none. Views: labelFor")
        AndroidView(modifier = Modifier.fillMaxWidth(), factory = { ctx ->
            LinearLayout(ctx).apply {
                val edit = EditText(ctx).apply { id = View.generateViewId(); minWidth = 400 }
                addView(TextView(ctx).apply { text = "Postcode"; labelFor = edit.id })
                addView(edit)
            }
        })
    }
    Section("3. aria-describedby") {
        Caption("Compose: none; Appt's hint-in-contentDescription. Views: none")
        Button(onClick = {}, modifier = Modifier.semantics { contentDescription = "Open report, opens in a new window" }) { Text("Open report") }
    }
    Section("4. aria-hidden") {
        Caption("Compose: hideFromAccessibility(). Views: importantForAccessibility = no")
        Row { Text("★", Modifier.semantics { hideFromAccessibility() }); Text(" Featured item") }
        AndroidView(factory = { ctx -> TextView(ctx).apply { text = "★ (Views, hidden star)"; importantForAccessibility = View.IMPORTANT_FOR_ACCESSIBILITY_NO } })
    }
    Section("5. aria-expanded") {
        Caption("Compose: expand / collapse actions alone, then with stateDescription. Views: actions handled in performAccessibilityAction")
        Button(onClick = { expanded = !expanded }, modifier = Modifier.semantics {
            if (expanded) collapse { expanded = false; true } else expand { expanded = true; true }
        }) { Text("Show details (actions only)") }
        Button(onClick = { expanded = !expanded }, modifier = Modifier.semantics {
            stateDescription = if (expanded) "Expanded" else "Collapsed"
            if (expanded) collapse { expanded = false; true } else expand { expanded = true; true }
        }) { Text("Show details (actions + stateDescription)") }
        if (expanded) Text("Delivery takes 3 to 5 days.")
        AndroidView(factory = { ctx ->
            LinearLayout(ctx).apply {
                orientation = LinearLayout.VERTICAL
                val panel = TextView(ctx).apply { text = "Delivery takes 3 to 5 days (Views)."; visibility = View.GONE }
                val button = Button(ctx).apply { text = "Show details (Views, actions only)" }
                fun toggle() { panel.visibility = if (panel.visibility == View.GONE) View.VISIBLE else View.GONE }
                button.setOnClickListener { toggle() }
                ViewCompat.setAccessibilityDelegate(button, object : AccessibilityDelegateCompat() {
                    override fun onInitializeAccessibilityNodeInfo(host: View, info: AccessibilityNodeInfoCompat) {
                        super.onInitializeAccessibilityNodeInfo(host, info)
                        info.addAction(if (panel.visibility == View.GONE) AccessibilityActionCompat.ACTION_EXPAND else AccessibilityActionCompat.ACTION_COLLAPSE)
                    }
                    override fun performAccessibilityAction(host: View, action: Int, args: Bundle?): Boolean {
                        if (action == AccessibilityActionCompat.ACTION_EXPAND.id || action == AccessibilityActionCompat.ACTION_COLLAPSE.id) { toggle(); return true }
                        return super.performAccessibilityAction(host, action, args)
                    }
                })
                addView(button); addView(panel)
            }
        })
    }
    Section("6. aria-checked") {
        Caption("Compose: toggleable(role = Checkbox); triStateToggleable for mixed. Views: isCheckable + isChecked")
        Row(Modifier.toggleable(value = agreed, role = Role.Checkbox, onValueChange = { agreed = it }), verticalAlignment = Alignment.CenterVertically) {
            Checkbox(checked = agreed, onCheckedChange = null); Text("Agree to terms")
        }
        Row(Modifier.triStateToggleable(state = ToggleableState.Indeterminate, role = Role.Checkbox, onClick = {}), verticalAlignment = Alignment.CenterVertically) {
            TriStateCheckbox(state = ToggleableState.Indeterminate, onClick = null); Text("Select all (mixed)")
        }
        AndroidView(factory = { ctx -> TextView(ctx).apply {
            var checked = true
            text = "Agree to terms (Views, custom checkable)"; isClickable = true; isFocusable = true; textSize = 18f
            ViewCompat.setAccessibilityDelegate(this, object : AccessibilityDelegateCompat() {
                override fun onInitializeAccessibilityNodeInfo(host: View, info: AccessibilityNodeInfoCompat) { super.onInitializeAccessibilityNodeInfo(host, info); info.isCheckable = true; info.isChecked = checked }
                override fun onInitializeAccessibilityEvent(host: View, event: android.view.accessibility.AccessibilityEvent) { super.onInitializeAccessibilityEvent(host, event); event.isChecked = checked }
            })
            setOnClickListener { checked = !checked; sendAccessibilityEvent(android.view.accessibility.AccessibilityEvent.TYPE_VIEW_CLICKED) }
        } })
    }
    Section("7. aria-selected") {
        Caption("Compose: selectable(selected). Views: isSelected")
        Row(Modifier.selectableGroup()) {
            listOf("Inbox", "Sent").forEachIndexed { i, t ->
                Text(t, Modifier.padding(8.dp).selectable(selected = i == 0, role = Role.Tab, onClick = {}).background(if (i == 0) Color(0x3336A0FF) else Color.Transparent))
            }
        }
        AndroidView(factory = { ctx -> Button(ctx).apply { text = "Inbox (Views)"; isSelected = true } })
    }
    Section("8. aria-pressed") {
        Caption("Compose: toggleable(role = Checkbox), as IconToggleButton does. Views: isChecked on a checkable node")
        FilledIconToggleButton(checked = pressed, onCheckedChange = { pressed = it }) { Text("B") }
        AndroidView(factory = { ctx -> android.widget.ToggleButton(ctx).apply { textOn = "Bold on"; textOff = "Bold off"; isChecked = true } })
    }
    Section("9. aria-disabled") {
        Caption("Compose: enabled = false / semantics { disabled() }. Views: isEnabled = false")
        Button(onClick = {}, enabled = false) { Text("Submit") }
        Text("Submit (semantics disabled)", Modifier.semantics { disabled() })
        AndroidView(factory = { ctx -> Button(ctx).apply { text = "Submit (Views)"; isEnabled = false } })
    }
    Section("10. aria-current") {
        Caption("selected on the current page")
        Row { listOf("Home", "Orders", "Account").forEachIndexed { i, t -> Text(t, Modifier.padding(8.dp).semantics { role = Role.Button; selected = i == 0 }) } }
    }
    Section("11. aria-busy") {
        Caption("No API on either")
        Text("Loading results")
    }
    Section("12. aria-invalid + aria-errormessage") {
        Caption("Compose: TextField isError + semantics { error() }. Views: setError + setContentInvalid")
        TextField(value = email, onValueChange = { email = it }, label = { Text("Email") }, isError = true,
            modifier = Modifier.semantics { error("Enter an email address in the correct format") })
        AndroidView(factory = { ctx -> EditText(ctx).apply {
            setText("craig@"); hint = "Email (Views)"; error = "Enter an email address in the correct format"
            nodeInfo { it.isContentInvalid = true; it.error = "Enter an email address in the correct format" }
        } })
    }
    Section("13. aria-live") {
        Caption("Compose: liveRegion Polite (+ contentDescription workaround). Views: setAccessibilityLiveRegion")
        Button(onClick = { basket++ }) { Text("Add item") }
        Text("$basket items in basket", Modifier.semantics { liveRegion = LiveRegionMode.Polite; contentDescription = "$basket items in basket" })
        AndroidView(factory = { ctx -> TextView(ctx).apply { text = "Live region (Views): idle"; ViewCompat.setAccessibilityLiveRegion(this, ViewCompat.ACCESSIBILITY_LIVE_REGION_POLITE); setOnClickListener { text = "Live region (Views): updated ${System.currentTimeMillis() % 1000}" }; isClickable = true } })
    }
    Section("14. aria-modal") {
        Caption("AlertDialog traps focus")
        Button(onClick = { showModal = true }) { Text("Delete item") }
        if (showModal) AlertDialog(onDismissRequest = { showModal = false }, title = { Text("Delete this item?") }, text = { Text("This cannot be undone.") },
            confirmButton = { TextButton(onClick = { showModal = false }) { Text("Delete") } }, dismissButton = { TextButton(onClick = { showModal = false }) { Text("Cancel") } })
    }
    Section("15. aria-valuenow / valuemin / valuemax / valuetext") {
        Caption("Compose: progressSemantics + setProgress. Views: setRangeInfo")
        Box(Modifier.fillMaxWidth().height(12.dp).background(Color.LightGray)
            .progressSemantics(volume.toFloat(), 0f..100f)
            .semantics { contentDescription = "Volume"; stateDescription = "$volume percent"; setProgress { volume = it.toInt(); true } }) {
            Box(Modifier.fillMaxWidth(volume / 100f).height(12.dp).background(Color.Blue))
        }
        AndroidView(factory = { ctx -> TextView(ctx).apply {
            text = "Volume (Views, range info)"
            nodeInfo { it.rangeInfo = RangeInfoCompat.obtain(RangeInfoCompat.RANGE_TYPE_PERCENT, 0f, 100f, 40f); it.contentDescription = "Volume" }
        } })
    }
    Section("16. aria-haspopup") {
        Caption("Compose: none. Views: setCanOpenPopup (silent)")
        Box {
            Button(onClick = { menuOpen = true }) { Text("Options") }
            DropdownMenu(expanded = menuOpen, onDismissRequest = { menuOpen = false }) { DropdownMenuItem(text = { Text("Rename") }, onClick = { menuOpen = false }); DropdownMenuItem(text = { Text("Delete") }, onClick = { menuOpen = false }) }
        }
        AndroidView(factory = { ctx -> Button(ctx).apply { text = "Options (Views, canOpenPopup)"; nodeInfo { it.setCanOpenPopup(true) } } })
    }
    Section("17. aria-level") {
        Caption("Compose: heading(), no level. Views: setAccessibilityHeading")
        Text("Delivery", style = MaterialTheme.typography.titleLarge, modifier = Modifier.semantics { heading() })
        AndroidView(factory = { ctx -> TextView(ctx).apply { text = "Returns (Views heading)"; textSize = 20f; ViewCompat.setAccessibilityHeading(this, true) } })
    }
    Section("18. aria-posinset / aria-setsize") {
        Caption("Compose: collectionInfo + collectionItemInfo. Views: setCollectionInfo + setCollectionItemInfo")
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
        Caption("No API; required in the label")
        var name by remember { mutableStateOf("") }
        TextField(value = name, onValueChange = { name = it }, label = { Text("Name (required)") })
    }
    Section("20. aria-roledescription") {
        Caption("Compose: none. Views: setRoleDescription")
        AndroidView(factory = { ctx -> TextView(ctx).apply { text = "Welcome to the tour (Views)"; isFocusable = true; nodeInfo { it.roleDescription = "Slide" } } })
    }
    Section("21. aria-controls / aria-owns / aria-flowto") {
        Caption("Compose: isTraversalGroup + traversalIndex. Views: accessibilityTraversalAfter")
        Column(Modifier.semantics { isTraversalGroup = true }) {
            Text("Filter panel content (read second)", Modifier.semantics { traversalIndex = 1f })
            Button(onClick = { showFilters = !showFilters }, modifier = Modifier.semantics { traversalIndex = 0f }) { Text("Toggle filters (read first)") }
        }
    }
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
        Text("Save (Box with Role.Button)", Modifier.clickable(role = Role.Button) {}.padding(8.dp))
    }
    Section("23. link") {
        Caption("Compose: LinkAnnotation inline only. Views: URLSpan inline only")
        Text(buildAnnotatedString {
            append("Read the ")
            withLink(LinkAnnotation.Url("https://example.com", TextLinkStyles(SpanStyle(color = Color.Blue, textDecoration = TextDecoration.Underline)))) { append("delivery policy") }
            append(".")
        })
        AndroidView(factory = { ctx -> TextView(ctx).apply { text = android.text.Html.fromHtml("Read the <a href=\"https://example.com\">delivery policy</a> (Views).", 0); movementMethod = android.text.method.LinkMovementMethod.getInstance() } })
    }
    Section("24. checkbox") {
        Row(Modifier.toggleable(value = updates, role = Role.Checkbox, onValueChange = { updates = it }), verticalAlignment = Alignment.CenterVertically) { Checkbox(checked = updates, onCheckedChange = null); Text("Send me updates") }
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
    }
    Section("28. combobox / listbox / option") {
        Caption("Compose: ExposedDropdownMenuBox, Role.DropdownList. Views: Spinner class name")
        ExposedDropdownMenuBox(expanded = countryOpen, onExpandedChange = { countryOpen = it }) {
            TextField(value = country, onValueChange = {}, readOnly = true, label = { Text("Country") }, modifier = Modifier.menuAnchor(MenuAnchorType.PrimaryNotEditable))
            ExposedDropdownMenu(expanded = countryOpen, onDismissRequest = { countryOpen = false }) {
                listOf("United Kingdom", "Ireland", "France").forEach { c -> DropdownMenuItem(text = { Text(c) }, onClick = { country = c; countryOpen = false }) }
            }
        }
        AndroidView(factory = { ctx -> Button(ctx).apply { text = "Country (Views, Spinner class)"; nodeInfo { it.className = "android.widget.Spinner" } } })
    }
    Section("29. slider") {
        Slider(value = brightness, onValueChange = { brightness = it }, valueRange = 0f..100f, modifier = Modifier.semantics { contentDescription = "Brightness" })
        AndroidView(factory = { ctx -> SeekBar(ctx).apply { max = 100; progress = 60; contentDescription = "Brightness (Views)" } })
    }
    Section("30. spinbutton") {
        Caption("Compose: Role.ValuePicker + setProgress")
        Row(verticalAlignment = Alignment.CenterVertically, modifier = Modifier.semantics { role = Role.ValuePicker; contentDescription = "Quantity"; stateDescription = "$quantity"; setProgress { quantity = it.toInt(); true } }.progressSemantics(quantity.toFloat(), 1f..10f, 8)) {
            IconButton(onClick = { if (quantity > 1) quantity-- }) { Text("-") }; Text("$quantity"); IconButton(onClick = { if (quantity < 10) quantity++ }) { Text("+") }
        }
    }
    Section("31. progressbar") {
        LinearProgressIndicator(progress = { 0.7f }, modifier = Modifier.fillMaxWidth().semantics { contentDescription = "Upload" })
        LinearProgressIndicator(modifier = Modifier.fillMaxWidth().semantics { contentDescription = "Working" })
        AndroidView(factory = { ctx -> ProgressBar(ctx, null, android.R.attr.progressBarStyleHorizontal).apply { max = 100; progress = 70; contentDescription = "Upload (Views)" } })
    }
    Section("32. heading") { Text("Your basket", style = MaterialTheme.typography.titleMedium, modifier = Modifier.semantics { heading() }) }
    Section("33. img") {
        Text("🚲", Modifier.semantics { role = Role.Image; contentDescription = "A red bicycle leaning on a wall" })
        Row { Text("●", Modifier.semantics { hideFromAccessibility() }); Text(" Decorative dot before this text") }
    }
    Section("34. list / listitem") {
        Caption("Compose: collectionInfo. Views: ListView class name + collection info")
        Column(Modifier.semantics { collectionInfo = CollectionInfo(3, 1) }) { listOf("Apples", "Pears", "Plums").forEachIndexed { i, t -> Text(t, Modifier.semantics { collectionItemInfo = CollectionItemInfo(i, 1, 0, 1) }) } }
    }
    Section("35. table / grid / row / cell") {
        Caption("collectionInfo rows and columns, collectionItemInfo per cell")
        Column(Modifier.semantics { collectionInfo = CollectionInfo(3, 2); contentDescription = "Prices" }) {
            listOf(listOf("Item", "Price"), listOf("Apples", "£1.20"), listOf("Pears", "£1.50")).forEachIndexed { r, row ->
                Row { row.forEachIndexed { c, cell -> Text(cell, Modifier.width(120.dp).semantics { collectionItemInfo = CollectionItemInfo(r, 1, c, 1) }) } }
            }
        }
    }
    Section("36. tablist / tab / tabpanel") {
        TabRow(selectedTabIndex = tab) { listOf("Summary", "Items").forEachIndexed { i, t -> Tab(selected = tab == i, onClick = { tab = i }, text = { Text(t) }) } }
        Text(if (tab == 0) "Two items, £2.70" else "Apples, Pears")
    }
    Section("37. menu / menuitem") {
        Box {
            Button(onClick = { editOpen = true }) { Text("Edit") }
            DropdownMenu(expanded = editOpen, onDismissRequest = { editOpen = false }) { listOf("Cut", "Copy", "Paste").forEach { DropdownMenuItem(text = { Text(it) }, onClick = { editOpen = false }) } }
        }
    }
    Section("38. dialog / alertdialog") {
        Caption("Compose: AlertDialog; custom Dialog with paneTitle")
        Row { Button(onClick = { showDialog = true }) { Text("Open dialog") }; Spacer(Modifier.width(8.dp)); Button(onClick = { showAlert = true }) { Text("Open alert dialog") } }
        if (showDialog) Dialog(onDismissRequest = { showDialog = false }) {
            Surface(Modifier.semantics { paneTitle = "Edit name" }) { Column(Modifier.padding(16.dp)) { Text("Edit name", style = MaterialTheme.typography.titleMedium); Button(onClick = { showDialog = false }) { Text("Done") } } }
        }
        if (showAlert) AlertDialog(onDismissRequest = { showAlert = false }, title = { Text("Discard changes?") }, confirmButton = { TextButton(onClick = { showAlert = false }) { Text("Discard") } }, dismissButton = { TextButton(onClick = { showAlert = false }) { Text("Keep") } })
    }
    Section("39. alert / status") {
        Caption("liveRegion Polite for status, Assertive for alert")
        Row { Button(onClick = { status = "Saved at ${System.currentTimeMillis() % 100000}" }) { Text("Save draft") }; Spacer(Modifier.width(8.dp)); Button(onClick = { alert = "Connection lost" }) { Text("Break connection") } }
        Text(status, Modifier.semantics { liveRegion = LiveRegionMode.Polite; contentDescription = status })
        Text(alert, Modifier.semantics { liveRegion = LiveRegionMode.Assertive; contentDescription = alert })
    }
    Section("40. tooltip") {
        Caption("Compose: TooltipBox. Views: tooltipText")
        TooltipBox(positionProvider = TooltipDefaults.rememberPlainTooltipPositionProvider(), tooltip = { PlainTooltip { Text("Prices include VAT") } }, state = rememberTooltipState()) { Button(onClick = {}) { Text("Info") } }
        AndroidView(factory = { ctx -> Button(ctx).apply { text = "Info (Views)"; tooltipText = "Prices include VAT" } })
    }
    Section("41. group / region") {
        Caption("Compose: isTraversalGroup keeps children; mergeDescendants merges; paneTitle for a region. Views: ViewGroup contentDescription")
        Row(Modifier.semantics { isTraversalGroup = true; contentDescription = "Delivery options" }) { Button(onClick = {}) { Text("Standard") }; Spacer(Modifier.width(8.dp)); Button(onClick = {}) { Text("Express") } }
        Row(Modifier.semantics(mergeDescendants = true) {}) { Text("Two items, "); Text("£2.70") }
        Column(Modifier.semantics { paneTitle = "Basket summary" }) { Text("Region with paneTitle") }
        AndroidView(factory = { ctx -> LinearLayout(ctx).apply { contentDescription = "Delivery options (Views)"; addView(Button(ctx).apply { text = "Standard" }); addView(Button(ctx).apply { text = "Express" }) } })
    }
    Section("42. banner / navigation / main / contentinfo") {
        Caption("No landmarks; paneTitle is the nearest thing")
        Column(Modifier.semantics { paneTitle = "Navigation" }) { Text("Landmarks have no equivalent.") }
    }
    Section("43. separator") { Text("Before the rule"); HorizontalDivider(); Text("After the rule") }
    Section("44. presentation / none") {
        Caption("clearAndSetSemantics {} drops a node's own semantics")
        Text("▢", Modifier.clearAndSetSemantics {})
        Text("Text after a presentational image")
    }
}
