package uk.co.craigabbott.a11yprobe.compose

import android.app.UiAutomation
import android.content.Intent
import android.graphics.Rect
import android.util.Log
import android.view.accessibility.AccessibilityNodeInfo
import androidx.test.ext.junit.runners.AndroidJUnit4
import androidx.test.platform.app.InstrumentationRegistry
import org.junit.Test
import org.junit.runner.RunWith

/**
 * Drives TalkBack by moving accessibility focus node by node with UiAutomation, leaving TalkBack
 * running so it announces each one. TalkBack's verbose log then holds the spoken text.
 *
 * It lives in the Compose probe's test APK but can walk any app on the phone, which is how the Views, React
 * Native and Flutter probes are recorded: UiAutomation sees whatever window is in front.
 *
 * Arguments (-e name value):
 *   app       the package of the app to walk; the default is the Compose probe. (Not called "package", because
 *             the test runner takes that to mean which tests to run.) For any other app, talkback-run.sh has already
 *             opened the entry's screen
 *   entry     the entry's name, for example aria-live; in the Compose probe its screen is opened first
 *   mode      walk (default) | click
 *   target    text of the node to focus and click (click mode), case-insensitive: a label that starts with it,
 *             or failing that a control whose label contains it
 *   clicks    how many clicks to perform (click mode), default 1
 *   nth       which match under that heading to use (click mode), default 1
 */
@RunWith(AndroidJUnit4::class)
class TalkBackWalker {
    private val tag = "probe"
    private val args = InstrumentationRegistry.getArguments()
    private val automation: UiAutomation =
        InstrumentationRegistry.getInstrumentation().getUiAutomation(UiAutomation.FLAG_DONT_SUPPRESS_ACCESSIBILITY_SERVICES)
    private val ownPackage = InstrumentationRegistry.getInstrumentation().targetContext.packageName
    private val own = args.getString("app", ownPackage) == ownPackage     // the Compose probe itself, which this test can reach into
    private var scrolled = 0     // how far another app's screen has been scrolled, worked out from what moved

    private fun mark(s: String) = Log.i(tag, "MARK ${s.replace('\n', ' ')}")     // one log line each, whatever the label holds
    /** The node's own text or description, else the text of its descendants joined, as a merged Compose node exposes it. */
    private fun label(n: AccessibilityNodeInfo): String {
        val own = (n.text?.toString()?.takeIf { it.isNotBlank() } ?: n.contentDescription?.toString() ?: "").trim()
        if (own.isNotEmpty()) return own
        val parts = ArrayList<String>()
        fun gather(x: AccessibilityNodeInfo?, depth: Int) {
            if (x == null || depth > 6) return
            val t = (x.text?.toString()?.takeIf { it.isNotBlank() } ?: x.contentDescription?.toString() ?: "").trim()
            if (t.isNotEmpty()) parts.add(t)
            for (i in 0 until x.childCount) gather(x.getChild(i), depth + 1)
        }
        for (i in 0 until n.childCount) gather(n.getChild(i), 1)
        return parts.joinToString(" ").trim()
    }

    /**
     * The Back button at the top of every entry's screen. It is not part of the entry, so it and its icon are left
     * out. The Views probe uses the platform's action bar, which calls its button "Navigate up".
     */
    private fun isBack(n: AccessibilityNodeInfo) = n.isClickable && label(n) in setOf(BACK_LABEL, "Navigate up")

    /**
     * The Guidance button beside it, which opens the entry's documentation. It is not part of the entry either. The
     * Views probe's action bar may draw its text in capitals, so the case is not compared.
     */
    private fun isGuidance(n: AccessibilityNodeInfo) = n.isClickable && label(n).equals(GUIDANCE_LABEL, ignoreCase = true)

    /** The node's own text or description, leaving out anything inside it. */
    private fun ownLabel(n: AccessibilityNodeInfo) = (n.text?.toString()?.takeIf { it.isNotBlank() } ?: n.contentDescription?.toString() ?: "").trim()

    /**
     * Nodes TalkBack would stop on: visible, not hidden from accessibility, and either actionable or carrying their
     * own text. UiAutomation is shown nodes that are hidden from accessibility and TalkBack is not, so those are
     * left out here; asking TalkBack to focus one sends its cursor somewhere else.
     */
    private fun speakable(n: AccessibilityNodeInfo): Boolean {
        if (!n.isVisibleToUser || !n.isImportantForAccessibility) return false
        if (n.isClickable || n.isCheckable || n.isEditable || n.isScreenReaderFocusable) return true
        // A slider or progress bar that names itself: it cannot be pressed, and may have a track drawn inside it.
        if ((n.isFocusable || n.rangeInfo != null) && ownLabel(n).isNotEmpty()) return true
        return label(n).isNotEmpty() && n.childCount == 0
    }

    private fun findBack(n: AccessibilityNodeInfo?): AccessibilityNodeInfo? {
        if (n == null) return null
        if (isBack(n)) return n
        for (i in 0 until n.childCount) findBack(n.getChild(i))?.let { return it }
        return null
    }

    /** Everything TalkBack would stop on, in reading order: down the screen, and left to right along a row. */
    private fun elements(root: AccessibilityNodeInfo?): ArrayList<AccessibilityNodeInfo> {
        val out = ArrayList<AccessibilityNodeInfo>(); collect(root, out)
        // The tree's own order is not always the order on screen: the Views action bar comes after the page in the tree.
        val place = out.associateWith { Rect().also { r -> it.getBoundsInScreen(r) } }
        // One row is placed by its middle, so things of different heights on a row stay in order. Something spanning
        // several rows, such as a table that is itself a stop, is placed by its top, ahead of the rows inside it.
        fun row(r: Rect) = (if (r.height() > 160) r.top + 20 else (r.top + r.bottom) / 2) / 40
        out.sortWith(compareBy({ row(place.getValue(it)) }, { place.getValue(it).left }))
        return out
    }

    private fun actionable(n: AccessibilityNodeInfo) = n.isClickable || n.isCheckable || n.isEditable || n.isFocusable || n.isScreenReaderFocusable

    /** `covered` is true inside a focusable node, which speaks for the plain text within it. */
    private fun collect(n: AccessibilityNodeInfo?, out: MutableList<AccessibilityNodeInfo>, covered: Boolean = false) {
        if (n == null || isBack(n) || isGuidance(n)) return      // skipping the button skips the icon inside it too
        var inside = covered
        if (speakable(n) && (!covered || actionable(n))) {
            out.add(n)
            if (n.isClickable || n.isCheckable || n.isEditable) return
            // A focusable node speaks for the text inside it, as a selected Compose tab or a merged group does. TalkBack
            // still stops on anything inside that is focusable itself: the rows of a Flutter table, or the button
            // inside the wrapper a Compose TooltipBox puts round it.
            if (n.isFocusable || n.isScreenReaderFocusable) inside = true
        }
        for (i in 0 until n.childCount) collect(n.getChild(i), out, inside)
    }

    /** Below this a node is only partly on screen. Worked out from the window, so it holds with the phone on its side. */
    private val screenBottom: Int
        get() = (automation.rootInActiveWindow?.let { Rect().also { r -> it.getBoundsInScreen(r) }.bottom } ?: 2424) - 124

    private fun fullyVisible(n: AccessibilityNodeInfo): Boolean {
        val r = Rect(); n.getBoundsInScreen(r); return n.isVisibleToUser && r.top >= 0 && r.bottom <= screenBottom
    }

    /**
     * Label, class, place on the page and what the node can do. The place matters because two components can carry
     * the same label. What it can do matters because a wrapper and the button inside it can share all three: a
     * Compose TooltipBox is a long-press target the same size as its button, and takes its label from it.
     */
    private fun key(n: AccessibilityNodeInfo): String {
        val r = Rect(); n.getBoundsInScreen(r)
        val offset = if (own) MainActivity.scrollState?.value ?: 0 else scrolled
        val does = (if (n.isClickable) "c" else "") + (if (n.isLongClickable) "l" else "")
        return "${label(n)}|${n.className}|${(r.top + offset) / 24}|${r.left / 24}|$does"
    }

    private var lastVisibleKeys: Set<String> = emptySet()

    /** Asks the app to scroll by half a screen; false once the visible nodes stop changing (bottom reached). */
    private fun advance(nodes: List<AccessibilityNodeInfo>): Boolean {
        val keys = nodes.filter { fullyVisible(it) }.map { label(it) + "|" + it.className }.toSet()
        if (keys == lastVisibleKeys && keys.isNotEmpty()) return false
        lastVisibleKeys = keys
        if (own) {
            val ctx = InstrumentationRegistry.getInstrumentation().targetContext
            ctx.sendBroadcast(Intent(MainActivity.ACTION_SCROLL).setPackage(ctx.packageName).putExtra("dy", 1000))
            Thread.sleep(1500)
            return true
        }
        // Another app: ask its scrolling container to scroll, then see how far a node that is still on screen moved.
        fun tops(list: List<AccessibilityNodeInfo>) = list.groupBy { label(it) + "|" + it.className }.filter { it.value.size == 1 }
            .mapValues { Rect().also { r -> it.value[0].getBoundsInScreen(r) }.top }
        val before = tops(nodes)
        val container = scrollable(automation.rootInActiveWindow) ?: return false
        if (!container.performAction(AccessibilityNodeInfo.ACTION_SCROLL_FORWARD)) return false
        Thread.sleep(1500)
        val after = elements(automation.rootInActiveWindow)
        val moved = tops(after).entries.firstNotNullOfOrNull { (k, top) -> before[k]?.let { it - top } } ?: 0
        if (moved == 0) return false
        scrolled += moved
        return true
    }

    private fun scrollable(n: AccessibilityNodeInfo?): AccessibilityNodeInfo? {
        if (n == null) return null
        if (n.isScrollable) return n
        for (i in 0 until n.childCount) scrollable(n.getChild(i))?.let { return it }
        return null
    }

    private fun focus(n: AccessibilityNodeInfo, settle: Long = 1800) {
        mark("focus \"${label(n)}\" class=${n.className}")
        n.performAction(AccessibilityNodeInfo.ACTION_ACCESSIBILITY_FOCUS)
        Thread.sleep(settle)
    }

    @Test
    fun run() {
        val ctx = InstrumentationRegistry.getInstrumentation().targetContext
        val entry = args.getString("entry", "")
        if (own) ctx.startActivity(Intent(ctx, MainActivity::class.java).putExtra(MainActivity.EXTRA_ENTRY, entry).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TASK))
        Thread.sleep(4000)
        // TalkBack focuses an element of its own choosing when a screen opens, and will not announce that element
        // again while it stays focused. So park the focus on the Back button first, which the walker leaves out.
        // Then whatever the walk reaches first is announced like everything else.
        findBack(automation.rootInActiveWindow)?.let { it.performAction(AccessibilityNodeInfo.ACTION_ACCESSIBILITY_FOCUS); Thread.sleep(1800) }
        if (args.getString("mode", "walk") == "click") click() else walk(entry)
    }

    private fun walk(entry: String) {
        val seen = HashSet<String>()
        mark("walk start entry=$entry")
        var guard = 0
        while (guard++ < 40) {
            val root = automation.rootInActiveWindow ?: break
            val nodes = elements(root)
            val keyed = nodes.filter { fullyVisible(it) }.map { it to key(it) }   // keyed before any focus can scroll the page
            for ((n, k) in keyed) {
                if (!seen.add(k)) continue
                focus(n)
            }
            if (!advance(nodes)) break
        }
        mark("walk end")
    }

    /**
     * The controls a label asks for, in screen order. A label can open with a drawn symbol ("☑ Agree to terms") or a
     * state word ("collapsed, Show details"), so when nothing starts with the words, any control containing them counts.
     * Something that can be pressed is taken ahead of something that cannot, so a wrapper that borrows its button's
     * label is not pressed in the button's place.
     */
    private fun matching(nodes: List<AccessibilityNodeInfo>, target: String): List<AccessibilityNodeInfo> {
        fun pressable(n: AccessibilityNodeInfo) = n.isClickable || n.isCheckable
        val starts = nodes.filter { label(it).lowercase().startsWith(target) }
        return starts.filter { pressable(it) }.ifEmpty { starts }
            .ifEmpty { nodes.filter { pressable(it) && label(it).lowercase().contains(target) } }
    }

    private fun click() {
        val target = args.getString("target", "").lowercase()
        val clicks = args.getString("clicks", "1").toInt()
        val nth = args.getString("nth", "1").toInt()
        mark("click start target=\"$target\" clicks=$clicks nth=$nth")
        var guard = 0
        while (guard++ < 40) {
            val root = automation.rootInActiveWindow ?: break
            val nodes = elements(root)
            val hit = matching(nodes, target).getOrNull(nth - 1)
            if (hit != null && fullyVisible(hit)) {
                focus(hit)
                repeat(clicks) {
                    mark("click \"${label(hit)}\"")
                    hit.performAction(AccessibilityNodeInfo.ACTION_CLICK)
                    Thread.sleep(2500)
                }
                mark("refocus elsewhere")
                nodes.firstOrNull { it != hit && label(it).isNotEmpty() }?.let { focus(it, 1500) }
                mark("refocus target")
                hit.refresh(); focus(hit)
                mark("click end"); return
            }
            if (!advance(nodes)) break
        }
        mark("click end, target not found")
    }
}
