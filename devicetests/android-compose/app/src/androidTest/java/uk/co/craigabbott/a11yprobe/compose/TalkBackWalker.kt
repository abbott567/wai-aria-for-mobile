package uk.co.craigabbott.a11yprobe.compose

import android.app.UiAutomation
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
 * Arguments (-e name value):
 *   mode   walk (default) | click
 *   from   section number to start at (walk), default 1
 *   to     section number to stop after (walk), default 44
 *   target text of the node to focus and click (click mode), matched as a prefix, case-insensitive
 *   clicks how many clicks to perform in click mode, default 1
 */
@RunWith(AndroidJUnit4::class)
class TalkBackWalker {
    private val tag = "probe"
    private val args = InstrumentationRegistry.getArguments()
    private val automation: UiAutomation =
        InstrumentationRegistry.getInstrumentation().getUiAutomation(UiAutomation.FLAG_DONT_SUPPRESS_ACCESSIBILITY_SERVICES)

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
    private fun sectionNumber(s: String): Int? = Regex("^(\\d+)\\. ").find(s)?.groupValues?.get(1)?.toInt()

    /** Nodes TalkBack would stop on: visible, and either actionable or carrying their own text. */
    private fun speakable(n: AccessibilityNodeInfo): Boolean {
        if (!n.isVisibleToUser) return false
        if (n.isClickable || n.isCheckable || n.isEditable || n.isScreenReaderFocusable) return true
        return label(n).isNotEmpty() && n.childCount == 0
    }

    private fun collect(n: AccessibilityNodeInfo?, out: MutableList<AccessibilityNodeInfo>) {
        if (n == null) return
        if (speakable(n)) { out.add(n); if (n.isClickable || n.isCheckable || n.isEditable) return }
        for (i in 0 until n.childCount) collect(n.getChild(i), out)
    }

    private val screenBottom = 2300  // below this a node is only partly on screen on the Pixel 9a

    private fun fullyVisible(n: AccessibilityNodeInfo): Boolean {
        val r = Rect(); n.getBoundsInScreen(r); return n.isVisibleToUser && r.top >= 0 && r.bottom <= screenBottom
    }

    private var lastVisibleKeys: Set<String> = emptySet()

    /** Asks the app to scroll by half a screen; false once the visible nodes stop changing (bottom reached). */
    private fun advance(root: AccessibilityNodeInfo, nodes: List<AccessibilityNodeInfo>): Boolean {
        val keys = nodes.filter { fullyVisible(it) }.map { label(it) + "|" + it.className }.toSet()
        if (keys == lastVisibleKeys && keys.isNotEmpty()) return false
        lastVisibleKeys = keys
        val ctx = InstrumentationRegistry.getInstrumentation().targetContext
        ctx.sendBroadcast(android.content.Intent(MainActivity.ACTION_SCROLL).setPackage(ctx.packageName).putExtra("dy", 1000))
        Thread.sleep(1500)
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
        ctx.startActivity(android.content.Intent(ctx, MainActivity::class.java).addFlags(android.content.Intent.FLAG_ACTIVITY_NEW_TASK or android.content.Intent.FLAG_ACTIVITY_CLEAR_TASK))
        Thread.sleep(4000)
        val mode = args.getString("mode", "walk")
        if (mode == "click") click() else walk()
    }

    private fun walk() {
        val from = args.getString("from", "1").toInt()
        val to = args.getString("to", "44").toInt()
        var section = 0
        val seen = HashSet<String>()
        mark("walk start from=$from to=$to")
        var guard = 0
        while (guard++ < 60) {
            val root = automation.rootInActiveWindow ?: break
            val nodes = ArrayList<AccessibilityNodeInfo>(); collect(root, nodes)
            for (n in nodes) {
                if (!fullyVisible(n)) continue
                sectionNumber(label(n))?.let { if (it > section) { section = it; mark("section $it") } }
                // Keyed without position, so a node seen again after a scroll is not announced twice.
                val key = "$section|${label(n)}|${n.className}"
                if (!seen.add(key)) continue
                if (section < from) continue
                if (section > to) { mark("walk end"); return }
                focus(n)
            }
            if (!advance(root, nodes)) break
        }
        mark("walk end")
    }

    private fun click() {
        val target = args.getString("target", "").lowercase()
        val clicks = args.getString("clicks", "1").toInt()
        mark("click start target=\"$target\" clicks=$clicks")
        var guard = 0
        while (guard++ < 60) {
            val root = automation.rootInActiveWindow ?: break
            val nodes = ArrayList<AccessibilityNodeInfo>(); collect(root, nodes)
            val hit = nodes.firstOrNull { label(it).lowercase().startsWith(target) }
            if (hit != null) {
                if (fullyVisible(hit)) {
                    focus(hit)
                    repeat(clicks) {
                        mark("click \"${label(hit)}\"")
                        hit.performAction(AccessibilityNodeInfo.ACTION_CLICK)
                        Thread.sleep(2500)
                    }
                    mark("refocus elsewhere")
                    nodes.firstOrNull { it != hit && label(it).isNotEmpty() }?.let { focus(it, 1500) }
                    mark("refocus target")
                    automation.rootInActiveWindow?.let { r2 -> val again = ArrayList<AccessibilityNodeInfo>(); collect(r2, again); again.firstOrNull { label(it).lowercase().startsWith(target) }?.let { focus(it) } }
                    mark("click end"); return
                }
            }
            if (!advance(root, nodes)) break
        }
        mark("click end, target not found")
    }
}
