package uk.co.craigabbott.a11yprobe.compose

import android.content.Context
import androidx.compose.foundation.background
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.safeDrawingPadding
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.automirrored.filled.ArrowBack
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.remember
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.semantics.heading
import androidx.compose.ui.semantics.semantics
import androidx.compose.ui.text.SpanStyle
import androidx.compose.ui.text.buildAnnotatedString
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.withStyle
import androidx.compose.ui.unit.dp
import org.json.JSONArray
import org.json.JSONObject

// The Guidance screen: an entry's documentation, opened from the Guidance button at the top of its screen.
//
// Everything on it comes from assets/guidance.json, which maintaining/build.py writes from the entry's data and
// recordings. The words, the section names and their order are all decided there; this file only draws the blocks
// it is given. To change what the screen says, change the entry's entry.yaml or build.py, rebuild, then rebuild
// the app.

/** What the button that opens this screen is called. The recorder leaves that button out, as it does Back. */
const val GUIDANCE_LABEL = "Guidance"

/** A stretch of a paragraph. `style` is "code", "bold" or empty. */
class GuidanceRun(val text: String, val style: String)

/** One thing to draw: a "heading", a "text" paragraph of runs, the lines of a recording ("pre"), or "small" print. */
class GuidanceBlock(val kind: String, val text: String, val spans: List<GuidanceRun>, val lines: List<String>)

/** The blocks for one entry, by its name, without any that belong to an iPhone. */
fun guidanceFor(context: Context, entry: String): List<GuidanceBlock> = try {
    val all = JSONObject(context.assets.open("guidance.json").bufferedReader().use { it.readText() }).getJSONObject("entries").optJSONArray(entry) ?: JSONArray()
    (0 until all.length()).map { all.getJSONObject(it) }.filter { it.optString("os", "android") == "android" }.map { b ->
        val spans = b.optJSONArray("spans") ?: JSONArray()
        val lines = b.optJSONArray("lines") ?: JSONArray()
        GuidanceBlock(b.getString("kind"), b.optString("text"),
            (0 until spans.length()).map { spans.getJSONObject(it) }.map { GuidanceRun(it.getString("text"), it.optString("style")) },
            (0 until lines.length()).map { lines.getString(it) })
    }
} catch (e: Exception) { emptyList() }

@Composable
fun GuidanceScreen(entry: String, back: () -> Unit) {
    val context = LocalContext.current
    val blocks = remember(entry) { guidanceFor(context, entry) }
    Column(Modifier.fillMaxSize().safeDrawingPadding()) {
        Row(Modifier.fillMaxWidth().padding(end = 16.dp), verticalAlignment = Alignment.CenterVertically) {
            IconButton(onClick = back) { Icon(Icons.AutoMirrored.Filled.ArrowBack, contentDescription = BACK_LABEL) }
            Text("Guidance", style = MaterialTheme.typography.headlineSmall, modifier = Modifier.padding(vertical = 12.dp).semantics { heading() })
        }
        // This screen keeps its scroll position to itself: MainActivity.scrollState stays with the entry's screen.
        Column(Modifier.fillMaxSize().verticalScroll(rememberScrollState()).padding(start = 16.dp, end = 16.dp, bottom = 48.dp), verticalArrangement = Arrangement.spacedBy(12.dp)) {
            if (blocks.isEmpty()) Text("No guidance was found for this entry.")
            for (block in blocks) when (block.kind) {
                "heading" -> Text(block.text, style = MaterialTheme.typography.titleLarge, modifier = Modifier.padding(top = 8.dp).semantics { heading() })
                "small" -> Text(block.text, style = MaterialTheme.typography.bodySmall, color = Color.Gray)
                "pre" -> Column(Modifier.fillMaxWidth().background(Color(0xFFEEEEEE), RoundedCornerShape(6.dp)).padding(10.dp), verticalArrangement = Arrangement.spacedBy(6.dp)) {
                    for (line in block.lines) Text(line, fontFamily = FontFamily.Monospace, style = MaterialTheme.typography.bodyMedium)
                }
                // One paragraph, with its code in a fixed-width face and its lead-in in bold.
                else -> Text(buildAnnotatedString {
                    for (run in block.spans) when (run.style) {
                        "code" -> withStyle(SpanStyle(fontFamily = FontFamily.Monospace)) { append(run.text) }
                        "bold" -> withStyle(SpanStyle(fontWeight = FontWeight.Bold)) { append(run.text) }
                        else -> append(run.text)
                    }
                })
            }
        }
    }
}
