package uk.co.craigabbott.a11yprobe.compose.attributes

import androidx.compose.material3.Text
import androidx.compose.material3.TextField
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import uk.co.craigabbott.a11yprobe.compose.Caption

/** The aria-labelledby screen. Each example sits between its markers, which carry its caption. */
@Composable
fun AriaLabelledby() {
    Caption("Named by one text element")

    // example: Named by one text element
    var postcode by remember { mutableStateOf("") }

    TextField(
        value = postcode,
        onValueChange = { postcode = it },
        label = { Text("Postcode") }
    )
    // end example

    Caption("Named by two text elements")

    // example: Named by two text elements
    var amount by remember { mutableStateOf("") }

    TextField(
        value = amount,
        onValueChange = { amount = it },
        label = { Text("Amount") },
        suffix = { Text("in pounds") }
    )
    // end example
}
