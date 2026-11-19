package uk.co.craigabbott.a11yprobe.views

import android.content.Context
import android.graphics.Color
import android.graphics.Typeface
import android.graphics.drawable.GradientDrawable
import android.text.SpannableStringBuilder
import android.text.Spanned
import android.text.style.StyleSpan
import android.text.style.TypefaceSpan
import android.view.View
import android.widget.LinearLayout
import org.json.JSONArray
import org.json.JSONObject

// The Guidance screen: an entry's documentation, opened from the Guidance button in the action bar of its screen.
//
// Everything on it comes from assets/guidance.json, which maintaining/build.py writes from the entry's data and
// recordings. The words, the section names and their order are all decided there; this file only draws the blocks
// it is given. To change what the screen says, change the entry's entry.yaml or build.py, rebuild, then rebuild
// the app.

/** What the button that opens this screen is called. The recorder leaves that button out, as it does Up. */
const val GUIDANCE_LABEL = "Guidance"

/** The views for one entry's guidance, by its name, top to bottom, without any block that belongs to an iPhone. */
fun Context.guidanceViews(entry: String): List<View> = try {
    val all = JSONObject(assets.open("guidance.json").bufferedReader().use { it.readText() }).getJSONObject("entries").optJSONArray(entry) ?: JSONArray()
    (0 until all.length()).map { all.getJSONObject(it) }.filter { it.optString("os", "android") == "android" }.map { guidanceView(it) }
        .ifEmpty { listOf(text("No guidance was found for this entry.")) }
} catch (e: Exception) { listOf(text("No guidance was found for this entry.")) }

/** One block: a "heading", a "text" paragraph of runs, the lines of a recording ("pre"), or "small" print. */
private fun Context.guidanceView(block: JSONObject): View = when (block.getString("kind")) {
    "heading" -> heading(block.optString("text")).apply { setPadding(0, dp(8), 0, 0) }
    "small" -> variant(block.optString("text"))
    "pre" -> LinearLayout(this).apply {
        orientation = LinearLayout.VERTICAL
        background = GradientDrawable().apply { setColor(Color.rgb(238, 238, 238)); cornerRadius = dp(6).toFloat() }
        setPadding(dp(10), dp(8), dp(10), dp(2))
        val lines = block.optJSONArray("lines") ?: JSONArray()
        for (i in 0 until lines.length()) {
            addView(text(lines.getString(i), 15f).apply { typeface = Typeface.MONOSPACE }, LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT).apply { bottomMargin = dp(6) })
        }
    }
    // One paragraph, with its code in a fixed-width face and its lead-in in bold.
    else -> text("").apply {
        val whole = SpannableStringBuilder()
        val spans = block.optJSONArray("spans") ?: JSONArray()
        for (i in 0 until spans.length()) {
            val run = spans.getJSONObject(i)
            val start = whole.length
            whole.append(run.getString("text"))
            when (run.optString("style")) {
                "code" -> whole.setSpan(TypefaceSpan("monospace"), start, whole.length, Spanned.SPAN_EXCLUSIVE_EXCLUSIVE)
                "bold" -> whole.setSpan(StyleSpan(Typeface.BOLD), start, whole.length, Spanned.SPAN_EXCLUSIVE_EXCLUSIVE)
            }
        }
        text = whole
    }
}
