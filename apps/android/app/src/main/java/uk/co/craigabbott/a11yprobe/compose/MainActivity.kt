package uk.co.craigabbott.a11yprobe.compose

import android.content.Intent
import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.compose.foundation.clickable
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

// The Compose test app: a home list of the attributes the guide covers, and one screen for each.
// Nothing on a screen is an Android View; Views has an app of its own.
// An entry's number only sets its place in the list. It is never shown.

/** One attribute: its place in the order, its name, and the screen that shows it. */
class Entry(val number: Int, val name: String, val screen: @Composable () -> Unit)

/**
 * Shows the home list, or one attribute's screen when started with the "entry" extra set to its name.
 * Opening an entry starts this activity again with that extra, so each is a screen of its own
 * with its own title, and Back returns to the list.
 */
class MainActivity : ComponentActivity() {
    companion object {
        const val EXTRA_ENTRY = "entry"
    }
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        val entry = entries.firstOrNull { it.name == intent.getStringExtra(EXTRA_ENTRY) }
        title = entry?.name ?: "ARIA Compose"
        setContent {
            MaterialTheme { Surface {
                if (entry == null) Home { name -> startActivity(Intent(this, MainActivity::class.java).putExtra(EXTRA_ENTRY, name)) }
                else EntryScreen(entry, back = { finish() })
            } }
        }
    }
}

@Composable
fun Home(open: (String) -> Unit) {
    Column(Modifier.fillMaxSize().safeDrawingPadding().verticalScroll(rememberScrollState()).padding(horizontal = 16.dp)) {
        Text("ARIA Compose", style = MaterialTheme.typography.headlineSmall, modifier = Modifier.padding(vertical = 12.dp).semantics { heading() })
        for (e in entries) {
            Text(e.name, Modifier.fillMaxWidth().clickable(role = Role.Button) { open(e.name) }.padding(vertical = 14.dp))
            HorizontalDivider()
        }
    }
}

@Composable
fun EntryScreen(entry: Entry, back: () -> Unit) {
    Column(Modifier.fillMaxSize().safeDrawingPadding()) {
        // A bar that stays put while the screen scrolls: Back to the list, then the attribute's name as the heading.
        Row(Modifier.fillMaxWidth().padding(end = 8.dp), verticalAlignment = Alignment.CenterVertically) {
            IconButton(onClick = back) { Icon(Icons.AutoMirrored.Filled.ArrowBack, contentDescription = "Back") }
            Text(entry.name, style = MaterialTheme.typography.headlineSmall, modifier = Modifier.weight(1f).padding(vertical = 12.dp).semantics { heading() })
        }
        Column(Modifier.fillMaxSize().verticalScroll(rememberScrollState()).padding(horizontal = 16.dp), verticalArrangement = Arrangement.spacedBy(10.dp)) { entry.screen() }
    }
}

/** The caption above an example, where a screen has more than one. The text is the option's name on the attribute's page. */
@Composable
fun Variant(name: String) = Text(name, style = MaterialTheme.typography.bodySmall, color = Color.Gray)
