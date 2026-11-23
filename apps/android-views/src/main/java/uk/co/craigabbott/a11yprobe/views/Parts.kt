package uk.co.craigabbott.a11yprobe.views

import android.content.Context
import android.graphics.Color
import android.view.Gravity
import android.view.View
import android.view.ViewGroup
import android.widget.Button
import android.widget.LinearLayout
import android.widget.TextView
import androidx.core.view.AccessibilityDelegateCompat
import androidx.core.view.ViewCompat
import androidx.core.view.accessibility.AccessibilityNodeInfoCompat

// The small pieces every screen uses.

fun Context.dp(n: Int) = (n * resources.displayMetrics.density).toInt()

fun Context.button(text: String, onClick: ((Button) -> Unit)? = null) = Button(this).apply {
    this.text = text
    if (onClick != null) setOnClickListener { onClick(this) }
}

fun Context.text(string: String, size: Float = 17f) = TextView(this).apply { text = string; textSize = size; setTextColor(Color.rgb(17, 17, 17)) }

/** A heading: text marked as an accessibility heading. */
fun Context.heading(string: String, size: Float = 20f) = text(string, size).apply { ViewCompat.setAccessibilityHeading(this, true) }

/**
 * Says which of the page's options the next component implements, where Views has more than one.
 * The text is the option's name on the entry page.
 */
fun Context.variant(name: String) = TextView(this).apply { text = name; textSize = 13f; setTextColor(Color.GRAY) }

fun Context.row(vararg views: View) = LinearLayout(this).apply {
    orientation = LinearLayout.HORIZONTAL; gravity = Gravity.CENTER_VERTICAL
    views.forEach { addView(it) }
}

fun Context.column(vararg views: View) = LinearLayout(this).apply {
    orientation = LinearLayout.VERTICAL
    views.forEach { addView(it) }
}

/** As wide as the screen, and as tall as it needs or as given. */
fun <T : View> T.wide(height: Int = ViewGroup.LayoutParams.WRAP_CONTENT): T = apply { layoutParams = ViewGroup.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, height) }

/** Attaches a node-info delegate to a View. */
fun View.nodeInfo(block: (AccessibilityNodeInfoCompat) -> Unit) {
    ViewCompat.setAccessibilityDelegate(this, object : AccessibilityDelegateCompat() {
        override fun onInitializeAccessibilityNodeInfo(host: View, info: AccessibilityNodeInfoCompat) {
            super.onInitializeAccessibilityNodeInfo(host, info); block(info)
        }
    })
}
