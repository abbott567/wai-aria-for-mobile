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
 * It lives in the native probe's test APK but can walk any app on the phone, which is how the React Native and
 * Flutter probes are recorded: UiAutomation sees whatever window is in front.
 *
 * Arguments (-e name value):
 *   app       the package of the app to walk; the default is the native probe. (Not called "package", because the
 *             test runner takes that to mean which tests to run.) For any other app, talkback-run.sh has already
 *             opened the entry's screen, and there are no framework headings to look under
 *   entry     the entry's name, for example aria-live; in the native probe its screen is opened first
 *   mode      walk (default) | click
 *   framework compose | views (click mode): the heading the target sits under
 *   target    text of the node to focus and click (click mode), matched as a prefix, case-insensitive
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
    private val native = args.getString("app", ownPackage) == ownPackage
    /** The native probe's two framework headings, in the order they appear on every screen. Other apps have none. */
    private val frameworks = if (native) listOf("Jetpack Compose", "Android Views") else emptyList()
    private var scrolled = 0     // how far another app's screen has been scrolled, worked out from what moved

    private fun mark(s: String) = Log.i(tag, "MARK $s")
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

    /** The framework a node is the heading for, if it is one of the screen's two framework headings. */
    private fun frameworkHeading(n: AccessibilityNodeInfo): String? = if (n.isHeading) frameworks.firstOrNull { it == label(n) } else null

    /** The Back button at the top of every entry's screen. It is not part of the entry, so it and its icon are left out. */
    private fun isBack(n: AccessibilityNodeInfo) = n.isClickable && label(n) == BACK_LABEL

    /** Nodes TalkBack would stop on: visible, and either actionable or carrying their own text. */
    private fun speakable(n: AccessibilityNodeInfo): Boolean {
        if (!n.isVisibleToUser) return false
        if (n.isClickable || n.isCheckable || n.isEditable || n.isScreenReaderFocusable) return true
        return label(n).isNotEmpty() && n.childCount == 0
    }

    private fun collect(n: AccessibilityNodeInfo?, out: MutableList<AccessibilityNodeInfo>) {
        if (n == null || isBack(n)) return      // skipping the button skips the icon inside it too
        if (speakable(n)) {
            out.add(n)
            if (n.isClickable || n.isCheckable || n.isEditable) return
            // In React Native and Flutter a focusable node speaks for everything inside it, so stop there.
            if (!native && (n.isFocusable || n.isScreenReaderFocusable)) return
        }
        for (i in 0 until n.childCount) collect(n.getChild(i), out)
    }

    private val screenBottom = 2300  // below this a node is only partly on screen on the Pixel 9a

    private fun fullyVisible(n: AccessibilityNodeInfo): Boolean {
        val r = Rect(); n.getBoundsInScreen(r); return n.isVisibleToUser && r.top >= 0 && r.bottom <= screenBottom
    }

    /** Label, class and place on the page. The place matters because both frameworks can carry the same label. */
    private fun key(n: AccessibilityNodeInfo): String {
        val r = Rect(); n.getBoundsInScreen(r)
        val offset = if (native) MainActivity.scrollState?.value ?: 0 else scrolled
        return "${label(n)}|${n.className}|${(r.top + offset) / 24}|${if (native) 0 else r.left / 24}"
    }

    private var lastVisibleKeys: Set<String> = emptySet()

    /** Asks the app to scroll by half a screen; false once the visible nodes stop changing (bottom reached). */
    private fun advance(nodes: List<AccessibilityNodeInfo>): Boolean {
        val keys = nodes.filter { fullyVisible(it) }.map { label(it) + "|" + it.className }.toSet()
        if (keys == lastVisibleKeys && keys.isNotEmpty()) return false
        lastVisibleKeys = keys
        if (native) {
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
        val after = ArrayList<AccessibilityNodeInfo>().also { collect(automation.rootInActiveWindow, it) }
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
        if (native) ctx.startActivity(Intent(ctx, MainActivity::class.java).putExtra(MainActivity.EXTRA_ENTRY, entry).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TASK))
        Thread.sleep(4000)
        // TalkBack focuses the first element when a screen opens and will not announce it again while it stays
        // focused. On an entry's screen that element is the Back button, which the walker leaves out, so nothing is
        // lost. If it is anything else, clear the focus so the element is announced when the walker reaches it.
        // Clearing it on the Back button would only make TalkBack focus and announce the button again.
        automation.rootInActiveWindow?.findFocus(AccessibilityNodeInfo.FOCUS_ACCESSIBILITY)?.let {
            if (!isBack(it)) { it.performAction(AccessibilityNodeInfo.ACTION_CLEAR_ACCESSIBILITY_FOCUS); Thread.sleep(1000) }
        }
        if (args.getString("mode", "walk") == "click") click() else walk(entry)
    }

    private fun walk(entry: String) {
        val seen = HashSet<String>()
        mark("walk start entry=$entry")
        var guard = 0
        while (guard++ < 40) {
            val root = automation.rootInActiveWindow ?: break
            val nodes = ArrayList<AccessibilityNodeInfo>(); collect(root, nodes)
            val keyed = nodes.filter { fullyVisible(it) }.map { it to key(it) }   // keyed before any focus can scroll the page
            for ((n, k) in keyed) {
                if (!seen.add(k)) continue
                frameworkHeading(n)?.let { mark("framework $it") }
                focus(n)
            }
            if (!advance(nodes)) break
        }
        mark("walk end")
    }

    private fun click() {
        val wanted = if (frameworks.isEmpty()) "" else if (args.getString("framework", "compose").lowercase().startsWith("v")) frameworks[1] else frameworks[0]
        val target = args.getString("target", "").lowercase()
        val clicks = args.getString("clicks", "1").toInt()
        val nth = args.getString("nth", "1").toInt()
        mark("click start framework=\"$wanted\" target=\"$target\" clicks=$clicks nth=$nth")
        var lastHeading = ""
        var guard = 0
        while (guard++ < 40) {
            val root = automation.rootInActiveWindow ?: break
            val nodes = ArrayList<AccessibilityNodeInfo>(); collect(root, nodes)
            // Which framework the top of this pass belongs to: the headings always come in the same order.
            val heads = nodes.mapNotNull { frameworkHeading(it) }
            var current = when { frameworks.isEmpty() -> ""; frameworks[0] in heads -> ""; frameworks[1] in heads -> frameworks[0]; else -> lastHeading }
            var matches = 0
            var hit: AccessibilityNodeInfo? = null
            for (n in nodes) {
                val h = frameworkHeading(n)
                if (h != null) { current = h; lastHeading = h; continue }
                if (current == wanted && label(n).lowercase().startsWith(target)) { matches++; if (matches == nth) { hit = n; break } }
            }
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
