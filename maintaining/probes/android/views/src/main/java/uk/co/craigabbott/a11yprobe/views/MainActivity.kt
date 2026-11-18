package uk.co.craigabbott.a11yprobe.views

import android.app.Activity
import android.content.Intent
import android.os.Bundle
import android.view.Gravity
import android.view.MenuItem
import android.view.View
import android.view.ViewGroup
import android.widget.Button
import android.widget.LinearLayout
import android.widget.ScrollView

// The A11y probe for Android Views: a home list of the 44 entries of the mapping, and one screen per entry.
// Each screen implements the options the entry's page recommends for Views and nothing else. The whole app is
// Views: a plain Activity, the platform's action bar and widgets, and no Compose anywhere.
// Each entry's name matches its folder under maintaining/entries; the build checks that they do.
// An entry's number only sets its place in the list. It is never shown.

/** One entry of the mapping: its place in the order, its name, and the views that implement it. */
class Entry(val number: Int, val name: String, val build: (Activity) -> List<View>)

/**
 * Shows the home list, or one entry's screen when started with the "entry" extra set to its name.
 * Opening an entry starts this activity again with that extra, so each entry is a screen of its own with its own
 * title, and Back or the action bar's Up button returns to the list.
 */
class MainActivity : Activity() {
    companion object { const val EXTRA_ENTRY = "entry" }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        val entry = (stateEntries + roleEntries).firstOrNull { it.name == intent.getStringExtra(EXTRA_ENTRY) }
        title = entry?.name ?: "A11y probe Views"
        val page = LinearLayout(this).apply { orientation = LinearLayout.VERTICAL; setPadding(dp(16), dp(12), dp(16), dp(48)) }
        if (entry == null) {
            for ((group, entries) in listOf("States and properties" to stateEntries, "Roles" to roleEntries)) {
                page.addView(heading(group, 18f).apply { setPadding(0, dp(12), 0, dp(4)) })
                for (e in entries) {
                    page.addView(Button(this, null, android.R.attr.borderlessButtonStyle).apply {
                        text = e.name; isAllCaps = false; textSize = 17f; gravity = Gravity.START or Gravity.CENTER_VERTICAL
                        setOnClickListener { startActivity(Intent(this@MainActivity, MainActivity::class.java).putExtra(EXTRA_ENTRY, e.name)) }
                    }, LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT))
                }
            }
        } else {
            actionBar?.setDisplayHomeAsUpEnabled(true)
            for (v in entry.build(this)) {
                val asked = v.layoutParams
                page.addView(v, LinearLayout.LayoutParams(asked?.width ?: ViewGroup.LayoutParams.WRAP_CONTENT, asked?.height ?: ViewGroup.LayoutParams.WRAP_CONTENT).apply { bottomMargin = dp(12) })
            }
        }
        val scroll = ScrollView(this).apply { addView(page) }
        setContentView(scroll)
    }

    override fun onOptionsItemSelected(item: MenuItem): Boolean =
        if (item.itemId == android.R.id.home) { finish(); true } else super.onOptionsItemSelected(item)
}
