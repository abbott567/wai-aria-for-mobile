package uk.co.craigabbott.a11yprobe.views.attributes

import android.app.Activity
import android.view.ContextThemeWrapper
import android.view.Gravity
import android.view.View
import android.widget.Button
import android.widget.CheckBox
import android.widget.ImageView
import android.widget.LinearLayout
import android.widget.TextView
import com.google.android.material.checkbox.MaterialCheckBox
import uk.co.craigabbott.a11yprobe.views.caption
import uk.co.craigabbott.a11yprobe.views.styled

/** The aria-checked screen. Each example sits between its markers, which carry its caption. */
fun ariaChecked(context: Activity): List<View> = buildList {
    add(context.caption("Checked or unchecked"))
    run {
        // example: Checked or unchecked
        val agree = CheckBox(context).apply {
            text = "Agree to terms"
            isChecked = true
        }
        // end example

        add(agree)
    }

    // Android's own checkbox has no indeterminate state. Material's has. Indeterminate to start with: a press checks
    // it, and after that it checks and unchecks.
    add(context.caption("Indeterminate"))
    run {
        // example: Indeterminate
        // MaterialCheckBox needs a Material theme. This app does not use one, so the checkbox is given one of its own.
        val material = ContextThemeWrapper(context, com.google.android.material.R.style.Theme_Material3_Light)

        val selectAll = MaterialCheckBox(material).apply {
            text = "Select all"
            checkedState = MaterialCheckBox.STATE_INDETERMINATE
        }
        // end example

        add(selectAll)
    }

    add(context.caption("Not set"))
    run {
        // example: Not set
        val read = Button(context).apply {
            text = "Read the terms"
        }
        // end example

        add(read)
    }

    // A mistake, shown on purpose so that it can be heard: the checkmark is drawn, but the row is only clickable, so
    // no state is given.
    add(context.caption("Don't: leave the state off"))
    run {
        // example: Don't: leave the state off
        var remember = true
        val tick = ImageView(context).apply { setImageResource(android.R.drawable.checkbox_on_background) }
        val label = TextView(context).apply { text = "Remember me" }

        val rememberMe = LinearLayout(context).apply {
            addView(tick)
            addView(label)
            setOnClickListener {
                remember = !remember
                tick.setImageResource(if (remember) android.R.drawable.checkbox_on_background else android.R.drawable.checkbox_off_background)
            }
        }
        // end example

        label.styled(); rememberMe.gravity = Gravity.CENTER_VERTICAL; rememberMe.isClickable = true
        add(rememberMe)
    }
}
