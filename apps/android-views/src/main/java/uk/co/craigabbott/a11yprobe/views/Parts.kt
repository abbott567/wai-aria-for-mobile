package uk.co.craigabbott.a11yprobe.views

import android.content.Context
import android.graphics.Color
import android.view.Gravity
import android.view.View
import android.widget.LinearLayout
import android.widget.TextView

// The small pieces every screen uses for its captions, layout and styling. Nothing here is an example: what a screen
// tests is written out in full in its own file, in attributes/.

fun Context.dp(n: Int) = (n * resources.displayMetrics.density).toInt()

/** The caption above an example. The text is the example's name on the attribute's page. */
fun Context.caption(name: String) = TextView(this).apply { text = name; textSize = 13f; setTextColor(Color.GRAY) }

/** Ordinary text beside an example, such as "Featured item". */
fun Context.text(string: String) = TextView(this).apply { text = string }.styled()

/** The app's text size and colour, for a text view that an example has built. */
fun <T : TextView> T.styled(): T = apply { textSize = 17f; setTextColor(Color.rgb(17, 17, 17)) }

fun Context.row(vararg views: View) = LinearLayout(this).apply {
    orientation = LinearLayout.HORIZONTAL; gravity = Gravity.CENTER_VERTICAL
    views.forEach { addView(it) }
}
