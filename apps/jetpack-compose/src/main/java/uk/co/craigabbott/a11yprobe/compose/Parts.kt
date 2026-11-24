package uk.co.craigabbott.a11yprobe.compose

import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.ui.graphics.Color

// The one piece every screen shares. Nothing here is an example: what a screen tests is written out in full in its
// own file, in attributes/.

/** The caption above an example. The text is the example's name on the attribute's page. */
@Composable
fun Caption(name: String) = Text(name, style = MaterialTheme.typography.bodySmall, color = Color.Gray)
