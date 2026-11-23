package uk.co.craigabbott.a11yprobe.views

import android.app.AlertDialog
import android.os.Build
import android.text.Html
import android.text.method.LinkMovementMethod
import android.view.ContextThemeWrapper
import android.view.View
import android.view.accessibility.AccessibilityEvent
import android.view.accessibility.AccessibilityNodeInfo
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
import com.google.android.material.checkbox.MaterialCheckBox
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
        // Android 16 (API 36) lets a field have more than one label: each text is added to the field's list of labels.
        val amountLabel = ctx.text("Amount ")
        val unitLabel = ctx.text(" in pounds")
        val amount = EditText(ctx).apply {
            id = View.generateViewId(); minWidth = ctx.dp(120)
            accessibilityDelegate = object : View.AccessibilityDelegate() {
                override fun onInitializeAccessibilityNodeInfo(host: View, info: AccessibilityNodeInfo) {
                    super.onInitializeAccessibilityNodeInfo(host, info)
                    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.BAKLAVA) {
                        info.addLabeledBy(amountLabel)
                        info.addLabeledBy(unitLabel)
                    }
                }
            }
        }
        // A mistake, shown on purpose so that it can be heard: the page says not to do this. Android linked the
        // field to the first text only (heard by hand on 23 November 2026).
        val amountBoth = EditText(ctx).apply { id = View.generateViewId(); minWidth = ctx.dp(120) }
        listOf(ctx.variant("Named by one text element"),
               ctx.row(ctx.text("Postcode ").apply { labelFor = edit.id }, edit),
               ctx.variant("Named by two text elements"),
               ctx.row(amountLabel, amount, unitLabel),
               ctx.variant("Don't: point both texts at the field with labelFor"),
               ctx.row(ctx.text("Amount ").apply { labelFor = amountBoth.id }, amountBoth, ctx.text(" in pounds").apply { labelFor = amountBoth.id }))
    },
    // Mark it not important
    Entry(4, "aria-hidden") { ctx ->
        // Every star has a description, so it would be read if nothing hid it.
        fun star() = ImageView(ctx).apply { setImageResource(android.R.drawable.star_big_on); contentDescription = "Star" }
        fun <V : View> V.important(value: Int) = apply { importantForAccessibility = value }
        listOf(ctx.variant("Hidden image"),
               ctx.row(star().important(View.IMPORTANT_FOR_ACCESSIBILITY_NO), ctx.text(" Featured item")),
               ctx.variant("Hidden text"),
               ctx.row(ctx.text("New").important(View.IMPORTANT_FOR_ACCESSIBILITY_NO), ctx.text(" Featured item")),
               ctx.variant("Hidden with everything inside it"),
               ctx.row(ctx.row(star(), ctx.text(" New")).important(View.IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS), ctx.text(" Featured item")),
               ctx.variant("Set to not hidden"),
               ctx.row(star().important(View.IMPORTANT_FOR_ACCESSIBILITY_YES), ctx.text(" Featured item")),
               ctx.variant("Not set"),
               ctx.row(star(), ctx.text(" Featured item")),
               // An image with no name and nothing set, like an image with no alt text on the web.
               ctx.variant("Not set, with no name"),
               ctx.row(ImageView(ctx).apply { setImageResource(android.R.drawable.star_big_on) }, ctx.text(" Featured item")),
               // A mistake, shown on purpose so that it can be heard: ARIA in HTML says not to hide focusable elements.
               ctx.variant("Don't: hide a control"),
               ctx.row(ctx.button("Save").important(View.IMPORTANT_FOR_ACCESSIBILITY_NO), ctx.text(" Featured item")))
    },
    Entry(6, "aria-checked") { ctx ->
        // Android's own checkbox has no indeterminate state. Material's has, but needs Material's theme, which this
        // app does not use, so that one checkbox is given it. Indeterminate to start with: a press checks it, and
        // after that it checks and unchecks.
        val selectAll = MaterialCheckBox(ContextThemeWrapper(ctx, com.google.android.material.R.style.Theme_Material3_Light)).apply {
            text = "Select all"; checkedState = MaterialCheckBox.STATE_INDETERMINATE
        }
        // A mistake, shown on purpose so that it can be heard: the checkmark is drawn, but the row is only clickable, so
        // no state is given.
        var remember = true
        val tick = ImageView(ctx).apply { setImageResource(android.R.drawable.checkbox_on_background) }
        val rememberMe = ctx.row(tick, ctx.text("Remember me")).apply {
            isClickable = true
            setOnClickListener { remember = !remember; tick.setImageResource(if (remember) android.R.drawable.checkbox_on_background else android.R.drawable.checkbox_off_background) }
        }
        listOf(ctx.variant("Checked or unchecked"), CheckBox(ctx).apply { text = "Agree to terms"; isChecked = true },
               ctx.variant("Indeterminate"), selectAll,
               ctx.variant("Not set"), ctx.button("Read the terms"),
               ctx.variant("Don't: leave the state off"), rememberMe)
    },
)
