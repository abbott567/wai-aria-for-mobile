package uk.co.craigabbott.a11yprobe.views.attributes

import android.app.Activity
import android.view.View
import android.widget.Button
import android.widget.ImageButton
import uk.co.craigabbott.a11yprobe.views.caption

/** The aria-label screen. Each example sits between its markers, which carry its caption. */
fun ariaLabel(context: Activity): List<View> = buildList {
    add(context.caption("An icon with no text"))
    run {
        // example: An icon with no text
        val search = ImageButton(context).apply {
            setImageResource(android.R.drawable.ic_menu_search)
            contentDescription = "Search"
        }
        // end example

        add(search)
    }

    add(context.caption("Visible text replaced"))
    run {
        // example: Visible text replaced
        val close = Button(context).apply {
            text = "X"
            contentDescription = "Close"
        }
        // end example

        add(close)
    }
}
