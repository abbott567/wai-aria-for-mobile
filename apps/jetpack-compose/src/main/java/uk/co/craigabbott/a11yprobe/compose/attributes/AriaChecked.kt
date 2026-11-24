package uk.co.craigabbott.a11yprobe.compose.attributes

import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.selection.toggleable
import androidx.compose.foundation.selection.triStateToggleable
import androidx.compose.material3.Button
import androidx.compose.material3.Checkbox
import androidx.compose.material3.Text
import androidx.compose.material3.TriStateCheckbox
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.semantics.Role
import androidx.compose.ui.semantics.semantics
import androidx.compose.ui.semantics.stateDescription
import androidx.compose.ui.state.ToggleableState
import uk.co.craigabbott.a11yprobe.compose.Caption

/** The aria-checked screen. Each example sits between its markers, which carry its caption. */
@Composable
fun AriaChecked() {
    Caption("Checked or unchecked")

    // example: Checked or unchecked
    var agreed by remember { mutableStateOf(true) }

    Row(
        Modifier
            .toggleable(value = agreed, role = Role.Checkbox, onValueChange = { agreed = it })
            .semantics { stateDescription = if (agreed) "ticked" else "not ticked" },
        verticalAlignment = Alignment.CenterVertically
    ) {
        Checkbox(checked = agreed, onCheckedChange = null)
        Text("Agree to terms")
    }
    // end example

    // Indeterminate to start with. A press checks it, and after that it checks and unchecks.
    Caption("Indeterminate")

    // example: Indeterminate
    var selectAll by remember { mutableStateOf(ToggleableState.Indeterminate) }

    Row(
        Modifier
            .triStateToggleable(
                state = selectAll,
                role = Role.Checkbox,
                onClick = { selectAll = if (selectAll == ToggleableState.On) ToggleableState.Off else ToggleableState.On }
            )
            .semantics {
                stateDescription = when (selectAll) {
                    ToggleableState.On -> "ticked"
                    ToggleableState.Off -> "not ticked"
                    else -> "partially ticked"
                }
            },
        verticalAlignment = Alignment.CenterVertically
    ) {
        TriStateCheckbox(state = selectAll, onClick = null)
        Text("Select all")
    }
    // end example

    Caption("Not set")

    // example: Not set
    Button(onClick = { }) {
        Text("Read the terms")
    }
    // end example

    // A mistake, shown on purpose so that it can be heard: the checkmark is drawn, but the row is only clickable, so
    // no state is given.
    Caption("Don't: leave the state off")

    // example: Don't: leave the state off
    var rememberMe by remember { mutableStateOf(true) }

    Row(
        Modifier.clickable { rememberMe = !rememberMe },
        verticalAlignment = Alignment.CenterVertically
    ) {
        Checkbox(checked = rememberMe, onCheckedChange = null)
        Text("Remember me")
    }
    // end example
}
