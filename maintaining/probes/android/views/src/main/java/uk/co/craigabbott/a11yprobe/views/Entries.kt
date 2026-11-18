package uk.co.craigabbott.a11yprobe.views

import android.app.AlertDialog
import android.text.Html
import android.text.method.LinkMovementMethod
import android.view.ContextThemeWrapper
import android.view.View
import android.view.accessibility.AccessibilityEvent
import android.widget.ArrayAdapter
import android.widget.CheckBox
import android.widget.EditText
import android.widget.ImageButton
import android.widget.ImageView
import android.widget.LinearLayout
import android.widget.ListView
import android.widget.NumberPicker
import android.widget.PopupMenu
import android.widget.ProgressBar
import android.widget.RadioButton
import android.widget.RadioGroup
import android.widget.SeekBar
import android.widget.Spinner
import android.widget.Switch
import android.widget.TextView
import android.widget.ToggleButton
import androidx.core.view.AccessibilityDelegateCompat
import androidx.core.view.ViewCompat
import androidx.core.view.accessibility.AccessibilityNodeInfoCompat
import androidx.core.view.accessibility.AccessibilityNodeInfoCompat.CollectionInfoCompat
import androidx.core.view.accessibility.AccessibilityNodeInfoCompat.CollectionItemInfoCompat
import com.google.android.material.tabs.TabLayout

// The 44 entries, in Android Views only. Each entry builds the views for its screen.
// The comment on each is the option's name on the entry's page.

private const val INVALID_EMAIL = "Enter an email address in the correct format"

val stateEntries = listOf(
    // Set the content description
    Entry(1, "aria-label") { ctx ->
        listOf(ImageButton(ctx).apply { setImageResource(android.R.drawable.ic_menu_search); contentDescription = "Search" })
    },
    // Set labelFor
    Entry(2, "aria-labelledby") { ctx ->
        val edit = EditText(ctx).apply { id = View.generateViewId(); minWidth = ctx.dp(200) }
        listOf(ctx.row(ctx.text("Postcode ").apply { labelFor = edit.id }, edit))
    },
    // Put the description in the content description
    Entry(3, "aria-describedby") { ctx ->
        listOf(ctx.button("Open report").apply { contentDescription = "Open report, opens in a new window" })
    },
    // Mark it not important
    Entry(4, "aria-hidden") { ctx ->
        listOf(ctx.row(ctx.text("★").apply { importantForAccessibility = View.IMPORTANT_FOR_ACCESSIBILITY_NO }, ctx.text(" Featured item")))
    },
    Entry(5, "aria-expanded") { ctx ->
        listOf(ctx.variant("Add the expand and collapse actions"), ctx.expandable("Show details", announce = false),
               ctx.variant("Also announce the change"), ctx.expandable("Show details", announce = true))
    },
    Entry(6, "aria-checked") { ctx ->
        val custom = TextView(ctx).apply {
            var checked = true
            text = "Agree to terms"; isClickable = true; isFocusable = true; textSize = 18f
            ViewCompat.setAccessibilityDelegate(this, object : AccessibilityDelegateCompat() {
                override fun onInitializeAccessibilityNodeInfo(host: View, info: AccessibilityNodeInfoCompat) {
                    super.onInitializeAccessibilityNodeInfo(host, info); info.className = "android.widget.CheckBox"; info.isCheckable = true; info.isChecked = checked
                }
                override fun onInitializeAccessibilityEvent(host: View, event: AccessibilityEvent) { super.onInitializeAccessibilityEvent(host, event); event.className = "android.widget.CheckBox"; event.isChecked = checked }
            })
            setOnClickListener { checked = !checked; ViewCompat.setStateDescription(this, if (checked) "ticked" else "not ticked"); sendAccessibilityEvent(AccessibilityEvent.TYPE_VIEW_CLICKED) }
        }
        listOf(ctx.variant("Use the CheckBox widget"), CheckBox(ctx).apply { text = "Agree to terms"; isChecked = true },
               ctx.variant("Custom view"), custom)
    },
    // Set isSelected
    Entry(7, "aria-selected") { ctx ->
        val folders = listOf("Inbox", "Sent").map { ctx.button(it) }
        folders.forEach { b -> b.setOnClickListener { folders.forEach { it.isSelected = it == b } } }
        folders[0].isSelected = true
        listOf(ctx.row(*folders.toTypedArray()))
    },
    // Use ToggleButton
    Entry(8, "aria-pressed") { ctx ->
        listOf(ToggleButton(ctx).apply { textOn = "Bold on"; textOff = "Bold off"; isChecked = true })
    },
    // Disable the view
    Entry(9, "aria-disabled") { ctx ->
        listOf(ctx.button("Submit").apply { isEnabled = false })
    },
    // Mark it selected
    Entry(10, "aria-current") { ctx ->
        val links = listOf("Home", "Orders", "Account").map { ctx.button(it) }
        links[0].isSelected = true
        listOf(ctx.row(*links.toTypedArray()))
    },
    // Use a polite live region
    Entry(11, "aria-busy") { ctx ->
        val status = ctx.text("Not started").apply { ViewCompat.setAccessibilityLiveRegion(this, ViewCompat.ACCESSIBILITY_LIVE_REGION_POLITE) }
        val load = ctx.button("Load results") {
            status.text = "Loading results"
            status.postDelayed({ status.text = "3 results loaded" }, 2000)
        }
        listOf(load, status)
    },
    // Set the error on the field
    Entry(12, "aria-invalid") { ctx ->
        var invalid = false
        val email = EditText(ctx).apply {
            setText("craig@"); hint = "Email"; minWidth = ctx.dp(240)
            nodeInfo { if (invalid) { it.isContentInvalid = true; it.error = INVALID_EMAIL } }
        }
        val validate = ctx.button("Validate") {
            val entered = email.text.toString()
            invalid = !entered.contains("@") || entered.endsWith("@")
            email.error = if (invalid) INVALID_EMAIL else null
        }
        listOf(email, validate)
    },
    // Make the view a live region
    Entry(13, "aria-live") { ctx ->
        var count = 0
        val basket = ctx.text("0 items in basket").apply { ViewCompat.setAccessibilityLiveRegion(this, ViewCompat.ACCESSIBILITY_LIVE_REGION_POLITE) }
        listOf(ctx.button("Add item") { count++; basket.text = "$count items in basket" }, basket)
    },
    // Use a Dialog
    Entry(14, "aria-modal") { ctx ->
        listOf(ctx.button("Delete item") { b ->
            AlertDialog.Builder(b.context).setTitle("Delete this item?").setMessage("This cannot be undone.").setPositiveButton("Delete", null).setNegativeButton("Cancel", null).show()
        })
    },
    // Use SeekBar
    Entry(15, "aria-valuenow") { ctx ->
        listOf(SeekBar(ctx).apply { max = 100; progress = 40; contentDescription = "Volume" }.wide())
    },
    // Use a Spinner class name or PopupMenu
    Entry(16, "aria-haspopup") { ctx ->
        listOf(ctx.button("Options") { b -> PopupMenu(b.context, b).apply { menu.add("Rename"); menu.add("Delete") }.show() }.apply { nodeInfo { it.className = "android.widget.Spinner" } })
    },
    // Mark it a heading
    Entry(17, "aria-level") { ctx ->
        listOf(ctx.heading("Delivery"))
    },
    // Set collection info
    Entry(18, "aria-posinset") { ctx ->
        listOf(LinearLayout(ctx).apply {
            orientation = LinearLayout.VERTICAL
            nodeInfo { it.setCollectionInfo(CollectionInfoCompat.obtain(3, 1, false)) }
            listOf("Apples", "Pears", "Plums").forEachIndexed { i, item ->
                addView(ctx.text(item).apply { isFocusable = true; nodeInfo { it.setCollectionItemInfo(CollectionItemInfoCompat.obtain(i, 1, 0, 1, false)) } })
            }
        })
    },
    // Put required in the label or hint
    Entry(19, "aria-required") { ctx ->
        listOf(EditText(ctx).apply { hint = "Name (required)"; minWidth = ctx.dp(240) })
    },
    // Set a role description
    Entry(20, "aria-roledescription") { ctx ->
        listOf(ctx.text("Welcome to the tour").apply { isFocusable = true; nodeInfo { it.roleDescription = "Slide" } })
    },
    // Order the elements
    Entry(21, "aria-controls") { ctx ->
        val panel = ctx.text("Filter panel content").apply { id = View.generateViewId(); visibility = View.GONE }
        val toggle = ctx.button("Toggle filters") { panel.visibility = if (panel.visibility == View.GONE) View.VISIBLE else View.GONE }.apply { id = View.generateViewId() }
        panel.accessibilityTraversalAfter = toggle.id
        listOf(ctx.column(toggle, panel))
    },
)

val roleEntries = listOf(
    // Use Button or the Button class name
    Entry(22, "button") { ctx ->
        listOf(ctx.button("Save"))
    },
    Entry(23, "link") { ctx ->
        val inline = ctx.text("").apply { text = Html.fromHtml("Read the <a href=\"https://example.com\">delivery policy</a>.", 0); movementMethod = LinkMovementMethod.getInstance() }
        listOf(ctx.variant("Inline links with URLSpan"), inline,
               ctx.variant("Standalone link"), ctx.button("Delivery policy").apply { nodeInfo { it.roleDescription = "Link" } })
    },
    // Use CheckBox
    Entry(24, "checkbox") { ctx ->
        listOf(CheckBox(ctx).apply { text = "Send me updates"; isChecked = true })
    },
    // Use RadioGroup and RadioButton
    Entry(25, "radio") { ctx ->
        listOf(RadioGroup(ctx).apply {
            addView(RadioButton(ctx).apply { id = View.generateViewId(); text = "Standard" })
            addView(RadioButton(ctx).apply { id = View.generateViewId(); text = "Express" })
            check(getChildAt(0).id)
        })
    },
    // Use Switch
    Entry(26, "switch") { ctx ->
        listOf(Switch(ctx).apply { text = "Notifications "; isChecked = true })
    },
    // Use EditText
    Entry(27, "textbox") { ctx ->
        listOf(ctx.variant("Text field"), EditText(ctx).apply { hint = "Town"; minWidth = ctx.dp(240) },
               ctx.variant("Search field"), EditText(ctx).apply { hint = "Search"; minWidth = ctx.dp(240) })
    },
    // Use Spinner or the Spinner class name
    Entry(28, "combobox") { ctx ->
        listOf(Spinner(ctx).apply {
            adapter = ArrayAdapter(ctx, android.R.layout.simple_spinner_dropdown_item, listOf("United Kingdom", "Ireland", "France")); contentDescription = "Country"
        })
    },
    // Use SeekBar
    Entry(29, "slider") { ctx ->
        listOf(SeekBar(ctx).apply { max = 100; progress = 60; contentDescription = "Brightness" }.wide())
    },
    // Use NumberPicker
    Entry(30, "spinbutton") { ctx ->
        listOf(NumberPicker(ctx).apply { minValue = 1; maxValue = 10; value = 2; contentDescription = "Quantity" })
    },
    // Use ProgressBar
    Entry(31, "progressbar") { ctx ->
        listOf(ProgressBar(ctx, null, android.R.attr.progressBarStyleHorizontal).apply { max = 100; progress = 70; contentDescription = "Upload" }.wide())
    },
    // Mark it a heading
    Entry(32, "heading") { ctx ->
        listOf(ctx.heading("Your basket", 18f))
    },
    // Image with a content description
    Entry(33, "img") { ctx ->
        val picture = ImageView(ctx).apply { setImageResource(android.R.drawable.ic_menu_gallery); contentDescription = "A red bicycle leaning on a wall" }
        val decoration = ImageView(ctx).apply { setImageResource(android.R.drawable.ic_menu_gallery); importantForAccessibility = View.IMPORTANT_FOR_ACCESSIBILITY_NO }
        listOf(picture, ctx.row(decoration, ctx.text(" Decorative image before this text")))
    },
    // Use RecyclerView or collection info (a ListView reports the list in the same way)
    Entry(34, "list") { ctx ->
        listOf(ListView(ctx).apply { adapter = ArrayAdapter(ctx, android.R.layout.simple_list_item_1, listOf("Apples", "Pears", "Plums")) }.wide(ctx.dp(160)))
    },
    // Collection info with rows and columns
    Entry(35, "table") { ctx ->
        val rows = listOf(listOf("Item", "Price"), listOf("Apples", "£1.20"), listOf("Pears", "£1.50"))
        listOf(LinearLayout(ctx).apply {
            orientation = LinearLayout.VERTICAL; contentDescription = "Prices"
            nodeInfo { it.className = "android.widget.GridView"; it.setCollectionInfo(CollectionInfoCompat.obtain(3, 2, false)) }
            rows.forEachIndexed { r, row ->
                addView(LinearLayout(ctx).apply {
                    row.forEachIndexed { c, cell -> addView(ctx.text(cell).apply { minWidth = ctx.dp(120); isFocusable = true; nodeInfo { it.setCollectionItemInfo(CollectionItemInfoCompat.obtain(r, 1, c, 1, r == 0)) } }) }
                })
            }
        })
    },
    // Use TabLayout
    Entry(36, "tablist") { ctx ->
        val panel = ctx.text("Two items, £2.70")
        val tabs = TabLayout(ContextThemeWrapper(ctx, com.google.android.material.R.style.Theme_MaterialComponents_Light)).apply {
            addTab(newTab().setText("Summary")); addTab(newTab().setText("Items"))
            addOnTabSelectedListener(object : TabLayout.OnTabSelectedListener {
                override fun onTabSelected(tab: TabLayout.Tab) { panel.text = if (tab.position == 0) "Two items, £2.70" else "Apples, Pears" }
                override fun onTabUnselected(tab: TabLayout.Tab) {}
                override fun onTabReselected(tab: TabLayout.Tab) {}
            })
        }.wide()
        listOf(tabs, panel)
    },
    // Use PopupMenu
    Entry(37, "menu") { ctx ->
        listOf(ctx.button("Edit") { b -> PopupMenu(b.context, b).apply { menu.add("Cut"); menu.add("Copy"); menu.add("Paste") }.show() })
    },
    // Use AlertDialog or DialogFragment
    Entry(38, "dialog") { ctx ->
        listOf(ctx.button("Open dialog") { b -> AlertDialog.Builder(b.context).setTitle("Edit name").setMessage("Change the name on this order.").setPositiveButton("Done", null).show() },
               ctx.button("Open alert dialog") { b -> AlertDialog.Builder(b.context).setTitle("Discard changes?").setMessage("This cannot be undone.").setPositiveButton("Discard", null).setNegativeButton("Keep", null).show() })
    },
    // Live region on the message view
    Entry(39, "alert") { ctx ->
        val status = ctx.text("").apply { ViewCompat.setAccessibilityLiveRegion(this, ViewCompat.ACCESSIBILITY_LIVE_REGION_POLITE) }
        val alert = ctx.text("").apply { ViewCompat.setAccessibilityLiveRegion(this, ViewCompat.ACCESSIBILITY_LIVE_REGION_ASSERTIVE) }
        listOf(ctx.button("Save draft") { status.text = "Saved" }, ctx.button("Break connection") { alert.text = "Connection lost" }, status, alert)
    },
    // Set tooltipText
    Entry(40, "tooltip") { ctx ->
        listOf(ctx.button("Info").apply { tooltipText = "Prices include VAT" })
    },
    Entry(41, "group") { ctx ->
        val group = ctx.row(ctx.button("Standard"), ctx.button("Express")).apply { contentDescription = "Delivery options" }
        val region = ctx.column(ctx.text("Two items, £2.70")).apply { ViewCompat.setAccessibilityPaneTitle(this, "Basket summary") }
        listOf(ctx.variant("Name the group, and accept it is not announced"), group, ctx.variant("Region"), region)
    },
    // Use headings, and a pane title for a major region
    Entry(42, "landmarks") { ctx ->
        val region = ctx.column(ctx.text("Region with a pane title")).apply { ViewCompat.setAccessibilityPaneTitle(this, "Navigation") }
        listOf(ctx.heading("Landmarks have no equivalent; use headings.", 18f), region)
    },
    // Keep it out of the tree
    Entry(43, "separator") { ctx ->
        val rule = View(ctx).apply { setBackgroundColor(0xFF888888.toInt()); importantForAccessibility = View.IMPORTANT_FOR_ACCESSIBILITY_NO }.wide(ctx.dp(1))
        listOf(ctx.text("Before the rule"), rule, ctx.text("After the rule"))
    },
    // Mark it not important
    Entry(44, "presentation") { ctx ->
        listOf(ctx.text("▢").apply { importantForAccessibility = View.IMPORTANT_FOR_ACCESSIBILITY_NO }, ctx.text("Text after a presentational image"))
    },
)
