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

// The attributes the guide covers so far, in Android Views only. Each entry builds the views for its screen.
// The comment on each is the option's name on the attribute's page.

val entries = listOf(
    // Set the content description
    Entry(1, "aria-label") { ctx ->
        listOf(ctx.variant("An icon with no text"),
               ImageButton(ctx).apply { setImageResource(android.R.drawable.ic_menu_search); contentDescription = "Search" },
               ctx.variant("Visible text replaced"),
               ctx.button("X").apply { contentDescription = "Close" })
    },
    // Set labelFor
    Entry(2, "aria-labelledby") { ctx ->
        val edit = EditText(ctx).apply { id = View.generateViewId(); minWidth = ctx.dp(200) }
        val amount = EditText(ctx).apply { id = View.generateViewId(); minWidth = ctx.dp(120) }
        listOf(ctx.variant("Named by one text element"),
               ctx.row(ctx.text("Postcode ").apply { labelFor = edit.id }, edit),
               ctx.variant("Named by two text elements"),
               ctx.row(ctx.text("Amount ").apply { labelFor = amount.id }, amount, ctx.text(" in pounds").apply { labelFor = amount.id }))
    },
    // Mark it not important
    Entry(4, "aria-hidden") { ctx ->
        listOf(ctx.row(ctx.text("★").apply { importantForAccessibility = View.IMPORTANT_FOR_ACCESSIBILITY_NO }, ctx.text(" Featured item")))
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
)
