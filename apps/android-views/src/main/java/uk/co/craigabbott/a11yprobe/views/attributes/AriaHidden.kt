package uk.co.craigabbott.a11yprobe.views.attributes

import android.app.Activity
import android.view.Gravity
import android.view.View
import android.widget.Button
import android.widget.ImageView
import android.widget.LinearLayout
import android.widget.TextView
import uk.co.craigabbott.a11yprobe.views.caption
import uk.co.craigabbott.a11yprobe.views.row
import uk.co.craigabbott.a11yprobe.views.styled
import uk.co.craigabbott.a11yprobe.views.text

/**
 * The aria-hidden screen. Each example sits between its markers, which carry its caption, and beside the text
 * "Featured item". Every star but one has a description, so it would be read if nothing hid it.
 */
fun ariaHidden(context: Activity): List<View> = buildList {
    add(context.caption("Hidden image"))
    run {
        // example: Hidden image
        val star = ImageView(context).apply {
            setImageResource(android.R.drawable.star_big_on)
            contentDescription = "Star"
            importantForAccessibility = View.IMPORTANT_FOR_ACCESSIBILITY_NO
        }
        // end example

        add(context.row(star, context.text(" Featured item")))
    }

    add(context.caption("Hidden text"))
    run {
        // example: Hidden text
        val new = TextView(context).apply {
            text = "New"
            importantForAccessibility = View.IMPORTANT_FOR_ACCESSIBILITY_NO
        }
        // end example

        add(context.row(new.styled(), context.text(" Featured item")))
    }

    add(context.caption("Hidden with everything inside it"))
    run {
        // example: Hidden with everything inside it
        val star = ImageView(context).apply {
            setImageResource(android.R.drawable.star_big_on)
            contentDescription = "Star"
        }
        val new = TextView(context).apply { text = " New" }

        val badge = LinearLayout(context).apply {
            addView(star)
            addView(new)
            importantForAccessibility = View.IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS
        }
        // end example

        new.styled(); badge.gravity = Gravity.CENTER_VERTICAL
        add(context.row(badge, context.text(" Featured item")))
    }

    add(context.caption("Set to not hidden"))
    run {
        // example: Set to not hidden
        val star = ImageView(context).apply {
            setImageResource(android.R.drawable.star_big_on)
            contentDescription = "Star"
            importantForAccessibility = View.IMPORTANT_FOR_ACCESSIBILITY_YES
        }
        // end example

        add(context.row(star, context.text(" Featured item")))
    }

    add(context.caption("Not set"))
    run {
        // example: Not set
        val star = ImageView(context).apply {
            setImageResource(android.R.drawable.star_big_on)
            contentDescription = "Star"
        }
        // end example

        add(context.row(star, context.text(" Featured item")))
    }

    // An image with no name and nothing set, like an image with no alt text on the web.
    add(context.caption("Not set, with no name"))
    run {
        // example: Not set, with no name
        val star = ImageView(context).apply {
            setImageResource(android.R.drawable.star_big_on)
        }
        // end example

        add(context.row(star, context.text(" Featured item")))
    }

    // A mistake, shown on purpose so that it can be heard: ARIA in HTML says not to hide focusable elements.
    add(context.caption("Don't: hide a control"))
    run {
        // example: Don't: hide a control
        val save = Button(context).apply {
            text = "Save"
            importantForAccessibility = View.IMPORTANT_FOR_ACCESSIBILITY_NO
        }
        // end example

        add(context.row(save, context.text(" Featured item")))
    }
}
