package uk.co.craigabbott.a11yprobe.compose

import android.os.Bundle
import android.view.View
import android.widget.Button
import android.widget.CheckBox
import android.widget.EditText
import android.widget.LinearLayout
import android.widget.ProgressBar
import android.widget.SeekBar
import android.widget.Switch
import android.widget.TextView
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.verticalScroll
import androidx.compose.foundation.progressSemantics
import androidx.compose.foundation.selection.selectable
import androidx.compose.foundation.selection.selectableGroup
import androidx.compose.foundation.selection.toggleable
import androidx.compose.foundation.selection.triStateToggleable
import androidx.compose.foundation.text.ClickableText
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.semantics.*
import androidx.compose.ui.state.ToggleableState
import androidx.compose.ui.text.LinkAnnotation
import androidx.compose.ui.text.SpanStyle
import androidx.compose.ui.text.TextLinkStyles
import androidx.compose.ui.text.buildAnnotatedString
import androidx.compose.ui.text.style.TextDecoration
import androidx.compose.ui.text.withLink
import androidx.compose.ui.unit.dp
import androidx.compose.ui.viewinterop.AndroidView
import androidx.compose.ui.window.Dialog
import androidx.lifecycle.lifecycleScope
import androidx.compose.foundation.gestures.scrollBy
import kotlinx.coroutines.launch
import androidx.core.view.AccessibilityDelegateCompat
import androidx.core.view.ViewCompat
import androidx.core.view.accessibility.AccessibilityNodeInfoCompat
import androidx.core.view.accessibility.AccessibilityNodeInfoCompat.AccessibilityActionCompat
import androidx.core.view.accessibility.AccessibilityNodeInfoCompat.CollectionInfoCompat
import androidx.core.view.accessibility.AccessibilityNodeInfoCompat.CollectionItemInfoCompat
import androidx.core.view.accessibility.AccessibilityNodeInfoCompat.RangeInfoCompat

// One numbered section per entry of the mapping, in ratings-matrix order.
// Each section shows the Jetpack Compose line's API, and the Android Views line's API where it differs.

class MainActivity : ComponentActivity() {
    companion object {
        /** Set by Probe(); the test walker scrolls the page through it so nothing is skipped at a page boundary. */
        var scrollState: androidx.compose.foundation.ScrollState? = null
        const val ACTION_SCROLL = "uk.co.craigabbott.a11yprobe.SCROLL"
    }
    private val scrollReceiver = object : android.content.BroadcastReceiver() {
        override fun onReceive(context: android.content.Context?, intent: android.content.Intent?) {
            val dy = intent?.getIntExtra("dy", 0) ?: 0
            val st = scrollState ?: return
            lifecycleScope.launch { st.scrollBy(dy.toFloat()) }
        }
    }
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        androidx.core.content.ContextCompat.registerReceiver(this, scrollReceiver, android.content.IntentFilter(ACTION_SCROLL), androidx.core.content.ContextCompat.RECEIVER_EXPORTED)
        setContent { MaterialTheme { Surface { Probe() } } }
    }
    override fun onDestroy() { unregisterReceiver(scrollReceiver); super.onDestroy() }
}

@Composable
fun Caption(text: String) = Text(text, style = MaterialTheme.typography.bodySmall, color = Color.Gray)

@Composable
fun Section(title: String, content: @Composable ColumnScope.() -> Unit) {
    Column(Modifier.fillMaxWidth().padding(vertical = 10.dp), verticalArrangement = Arrangement.spacedBy(6.dp)) {
        Text(title, style = MaterialTheme.typography.titleMedium, modifier = Modifier.semantics { heading() })
        content()
    }
    HorizontalDivider()
}

/** Attaches a node-info delegate to a View, for the Android Views lines. */
fun View.nodeInfo(block: (AccessibilityNodeInfoCompat) -> Unit) {
    ViewCompat.setAccessibilityDelegate(this, object : AccessibilityDelegateCompat() {
        override fun onInitializeAccessibilityNodeInfo(host: View, info: AccessibilityNodeInfoCompat) {
            super.onInitializeAccessibilityNodeInfo(host, info); block(info)
        }
    })
}

@Composable
fun Probe() {
    val scroll = rememberScrollState()
    MainActivity.scrollState = scroll
    Column(Modifier.fillMaxSize().verticalScroll(scroll).padding(horizontal = 16.dp)) {
        Text("A11y probe (Compose)", style = MaterialTheme.typography.headlineSmall, modifier = Modifier.padding(vertical = 12.dp).semantics { heading() })
        StatesSections()
        RolesSections()
    }
}
