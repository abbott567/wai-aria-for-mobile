package uk.co.craigabbott.a11yprobe.compose

import android.content.Intent
import android.os.Bundle
import android.view.View
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.compose.foundation.clickable
import androidx.compose.foundation.gestures.scrollBy
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.automirrored.filled.ArrowBack
import androidx.compose.material3.*
import androidx.compose.runtime.Composable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.semantics.Role
import androidx.compose.ui.semantics.heading
import androidx.compose.ui.semantics.semantics
import androidx.compose.ui.unit.dp
import androidx.core.view.AccessibilityDelegateCompat
import androidx.core.view.ViewCompat
import androidx.core.view.accessibility.AccessibilityNodeInfoCompat
import androidx.lifecycle.lifecycleScope
import kotlinx.coroutines.launch

// The A11y probe: a home list of the 44 entries of the mapping, and one screen per entry.
// Each screen has one headed group per framework, Jetpack Compose and Android Views, and each group
// implements the options the entry's page recommends for that framework and nothing else.
// Each entry's name matches its folder under maintaining/entries; the build checks that they do.
// An entry's number only sets its place in the list. It is never shown.

/** One entry of the mapping: its place in the order, its name, and the screen that implements it. */
class Entry(val number: Int, val name: String, val screen: @Composable () -> Unit)

/**
 * Shows the home list, or one entry's screen when started with the "entry" extra set to its name.
 * Opening an entry starts this activity again with that extra, so each entry is a screen of its own
 * with its own title, and Back returns to the list.
 */
class MainActivity : ComponentActivity() {
    companion object {
        const val EXTRA_ENTRY = "entry"
        /** Set by the screen on show; the test walker scrolls the page through it so nothing is skipped at a page boundary. */
        var scrollState: androidx.compose.foundation.ScrollState? = null
        const val ACTION_SCROLL = "uk.co.craigabbott.a11yprobe.SCROLL"
    }
    private val scrollReceiver = object : android.content.BroadcastReceiver() {
        override fun onReceive(context: android.content.Context?, intent: Intent?) {
            val dy = intent?.getIntExtra("dy", 0) ?: 0
            val st = scrollState ?: return
            lifecycleScope.launch { st.scrollBy(dy.toFloat()) }
        }
    }
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        androidx.core.content.ContextCompat.registerReceiver(this, scrollReceiver, android.content.IntentFilter(ACTION_SCROLL), androidx.core.content.ContextCompat.RECEIVER_EXPORTED)
        val entry = (stateEntries + roleEntries).firstOrNull { it.name == intent.getStringExtra(EXTRA_ENTRY) }
        title = entry?.name ?: "A11y probe"
        setContent {
            MaterialTheme { Surface {
                if (entry == null) Home { name -> startActivity(Intent(this, MainActivity::class.java).putExtra(EXTRA_ENTRY, name)) }
                else EntryScreen(entry, back = { finish() })
            } }
        }
    }
    override fun onDestroy() { unregisterReceiver(scrollReceiver); super.onDestroy() }
}

@Composable
fun Home(open: (String) -> Unit) {
    val scroll = rememberScrollState()
    MainActivity.scrollState = scroll
    Column(Modifier.fillMaxSize().safeDrawingPadding().verticalScroll(scroll).padding(horizontal = 16.dp)) {
        Text("A11y probe", style = MaterialTheme.typography.headlineSmall, modifier = Modifier.padding(vertical = 12.dp).semantics { heading() })
        for ((heading, entries) in listOf("States and properties" to stateEntries, "Roles" to roleEntries)) {
            Text(heading, style = MaterialTheme.typography.titleMedium, modifier = Modifier.padding(top = 12.dp, bottom = 4.dp).semantics { heading() })
            for (e in entries) {
                Text(e.name, Modifier.fillMaxWidth().clickable(role = Role.Button) { open(e.name) }.padding(vertical = 14.dp))
                HorizontalDivider()
            }
        }
    }
}

@Composable
fun EntryScreen(entry: Entry, back: () -> Unit) {
    val scroll = rememberScrollState()
    MainActivity.scrollState = scroll
    Column(Modifier.fillMaxSize().safeDrawingPadding()) {
        // A bar that stays put while the entry scrolls: Back to the list, then the entry's name as the screen's heading.
        Row(Modifier.fillMaxWidth().padding(end = 16.dp), verticalAlignment = Alignment.CenterVertically) {
            IconButton(onClick = back) { Icon(Icons.AutoMirrored.Filled.ArrowBack, contentDescription = BACK_LABEL) }
            Text(entry.name, style = MaterialTheme.typography.headlineSmall, modifier = Modifier.padding(vertical = 12.dp).semantics { heading() })
        }
        Column(Modifier.fillMaxSize().verticalScroll(scroll).padding(horizontal = 16.dp)) { entry.screen() }
    }
}

/** What the Back button at the top of an entry's screen is called. The recorder leaves that button out. */
const val BACK_LABEL = "Back"

/** One framework's components on an entry's screen, under a heading that names the framework. */
@Composable
fun Framework(name: String, content: @Composable ColumnScope.() -> Unit) {
    Column(Modifier.fillMaxWidth().padding(vertical = 10.dp), verticalArrangement = Arrangement.spacedBy(6.dp)) {
        Text(name, style = MaterialTheme.typography.titleMedium, modifier = Modifier.semantics { heading() })
        content()
    }
    HorizontalDivider()
}

@Composable fun Compose(content: @Composable ColumnScope.() -> Unit) = Framework("Jetpack Compose", content)
@Composable fun Views(content: @Composable ColumnScope.() -> Unit) = Framework("Android Views", content)

/**
 * Says which of the page's options the next component implements, where a framework has more than one.
 * The text is the option's name on the entry page.
 */
@Composable
fun Variant(name: String) = Text(name, style = MaterialTheme.typography.bodySmall, color = Color.Gray)

/** Stands in where the app has no component for a framework yet. */
@Composable
fun NoComponent(framework: String) = Text("No $framework component yet.", style = MaterialTheme.typography.bodySmall, color = Color.Gray)

/** Attaches a node-info delegate to a View, for the Android Views options. */
fun View.nodeInfo(block: (AccessibilityNodeInfoCompat) -> Unit) {
    ViewCompat.setAccessibilityDelegate(this, object : AccessibilityDelegateCompat() {
        override fun onInitializeAccessibilityNodeInfo(host: View, info: AccessibilityNodeInfoCompat) {
            super.onInitializeAccessibilityNodeInfo(host, info); block(info)
        }
    })
}
