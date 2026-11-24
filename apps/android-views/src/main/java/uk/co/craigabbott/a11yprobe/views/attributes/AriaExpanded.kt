package uk.co.craigabbott.a11yprobe.views.attributes

import android.app.Activity
import android.os.Build
import android.view.View
import android.view.accessibility.AccessibilityEvent
import android.view.accessibility.AccessibilityManager
import android.view.accessibility.AccessibilityNodeInfo
import android.widget.Button
import android.widget.TextView
import uk.co.craigabbott.a11yprobe.views.caption
import uk.co.craigabbott.a11yprobe.views.styled

/** The arrow on a button: down when collapsed and up when expanded. A drawable on a button is not read. */
private fun arrow(button: Button, open: Boolean) =
    button.setCompoundDrawablesRelativeWithIntrinsicBounds(0, 0, if (open) android.R.drawable.arrow_up_float else android.R.drawable.arrow_down_float, 0)

/** The aria-expanded screen. Each example sits between its markers, which carry its caption. */
fun ariaExpanded(context: Activity): List<View> = buildList {
    // Android 16 (API 36) gives a node an expanded state. When it changes, the button sends an event to say so. The
    // event is sent only while an accessibility service is running: sendAccessibilityEventUnchecked throws when none
    // is, which closed the app at a press with TalkBack off (seen on 24 November 2026).
    add(context.caption("Collapsed or expanded"))
    run {
        // example: Collapsed or expanded
        val details = TextView(context).apply { text = "Standard delivery takes 3 to 5 working days."; visibility = View.GONE }
        val delivery = Button(context).apply { text = "Delivery options" }
        val accessibility = context.getSystemService(AccessibilityManager::class.java)

        delivery.accessibilityDelegate = object : View.AccessibilityDelegate() {
            override fun onInitializeAccessibilityNodeInfo(host: View, info: AccessibilityNodeInfo) {
                super.onInitializeAccessibilityNodeInfo(host, info)
                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.BAKLAVA) {
                    info.setExpandedState(
                        if (details.visibility == View.VISIBLE) AccessibilityNodeInfo.EXPANDED_STATE_FULL
                        else AccessibilityNodeInfo.EXPANDED_STATE_COLLAPSED)
                }
            }
        }
        delivery.setOnClickListener {
            details.visibility = if (details.visibility == View.VISIBLE) View.GONE else View.VISIBLE
            arrow(delivery, details.visibility == View.VISIBLE) // hide
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.BAKLAVA && accessibility.isEnabled) {
                delivery.sendAccessibilityEventUnchecked(AccessibilityEvent(AccessibilityEvent.TYPE_WINDOW_CONTENT_CHANGED).apply {
                    contentChangeTypes = AccessibilityEvent.CONTENT_CHANGE_TYPE_EXPANDED
                })
            }
        }
        // end example

        arrow(delivery, false)
        add(delivery); add(details.styled())
    }

    add(context.caption("Not set"))
    run {
        // example: Not set
        val contact = Button(context).apply { text = "Contact us" }
        // end example

        add(contact)
    }

    // A mistake, shown on purpose so that it can be heard: the arrow turns and the text shows, but no state is given.
    add(context.caption("Don't: leave the state off"))
    run {
        // example: Don't: leave the state off
        val policy = TextView(context).apply { text = "You can return an item within 30 days."; visibility = View.GONE }
        val returns = Button(context).apply { text = "Returns policy" }

        returns.setOnClickListener {
            policy.visibility = if (policy.visibility == View.VISIBLE) View.GONE else View.VISIBLE
            arrow(returns, policy.visibility == View.VISIBLE) // hide
        }
        // end example

        arrow(returns, false)
        add(returns); add(policy.styled())
    }
}
