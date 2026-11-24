package uk.co.craigabbott.a11yprobe.views.attributes

import android.app.Activity
import android.os.Build
import android.view.View
import android.view.accessibility.AccessibilityNodeInfo
import android.widget.EditText
import android.widget.TextView
import uk.co.craigabbott.a11yprobe.views.caption
import uk.co.craigabbott.a11yprobe.views.dp
import uk.co.craigabbott.a11yprobe.views.row
import uk.co.craigabbott.a11yprobe.views.styled

/** The aria-labelledby screen. Each example sits between its markers, which carry its caption. */
fun ariaLabelledby(context: Activity): List<View> = buildList {
    add(context.caption("Named by one text element"))
    run {
        // example: Named by one text element
        val field = EditText(context).apply { id = View.generateViewId() }

        val label = TextView(context).apply {
            text = "Postcode "
            labelFor = field.id
        }
        // end example
        field.minWidth = context.dp(200)
        add(context.row(label.styled(), field))
    }

    add(context.caption("Named by two text elements"))
    run {
        // Android 16 (API 36) lets a field have more than one label: each text is added to the field's list of labels.
        // example: Named by two text elements
        val before = TextView(context).apply { text = "Amount " }
        val after = TextView(context).apply { text = " in pounds" }

        val amount = EditText(context).apply {
            accessibilityDelegate = object : View.AccessibilityDelegate() {
                override fun onInitializeAccessibilityNodeInfo(host: View, info: AccessibilityNodeInfo) {
                    super.onInitializeAccessibilityNodeInfo(host, info)
                    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.BAKLAVA) {
                        info.addLabeledBy(before)
                        info.addLabeledBy(after)
                    }
                }
            }
        }
        // end example
        amount.id = View.generateViewId(); amount.minWidth = context.dp(120)
        add(context.row(before.styled(), amount, after.styled()))
    }

    // A mistake, shown on purpose so that it can be heard: the page says not to do this. Android linked the field to
    // the first text only (heard by hand on 23 November 2026).
    add(context.caption("Don't: point both texts at the field with labelFor"))
    run {
        // example: Don't: point both texts at the field with labelFor
        val amount = EditText(context).apply { id = View.generateViewId() }

        val before = TextView(context).apply {
            text = "Amount "
            labelFor = amount.id
        }
        val after = TextView(context).apply {
            text = " in pounds"
            labelFor = amount.id
        }
        // end example
        amount.minWidth = context.dp(120)
        add(context.row(before.styled(), amount, after.styled()))
    }
}
