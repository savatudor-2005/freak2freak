package com.freak2freak.ui.components

import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.clickable
import androidx.compose.foundation.interaction.MutableInteractionSource
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.text.BasicTextField
import androidx.compose.foundation.text.KeyboardOptions
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.Clear
import androidx.compose.material.icons.filled.Search
import androidx.compose.material3.Icon
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.focus.FocusRequester
import androidx.compose.ui.focus.focusRequester
import androidx.compose.ui.focus.onFocusChanged
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.SolidColor
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.text.input.ImeAction
import androidx.compose.ui.tooling.preview.Preview
import androidx.compose.ui.unit.dp
import com.freak2freak.R
import com.freak2freak.ui.theme.FreakTheme
import com.freak2freak.ui.theme.accentDefault
import com.freak2freak.ui.theme.bgSurface
import com.freak2freak.ui.theme.cardShape
import com.freak2freak.ui.theme.spaceLg
import com.freak2freak.ui.theme.spaceMd
import com.freak2freak.ui.theme.spaceSm
import com.freak2freak.ui.theme.spaceXl
import com.freak2freak.ui.theme.textMuted
import com.freak2freak.ui.theme.textPrimary

@Composable
fun SearchBar(
    query: String,
    onQueryChange: (String) -> Unit,
    onClear: () -> Unit,
    modifier: Modifier = Modifier,
    focusRequester: FocusRequester
) {
    var isFocused by remember { mutableStateOf(false) }

    BasicTextField(
        value = query,
        onValueChange = onQueryChange,
        modifier = modifier
            .fillMaxWidth()
            .focusRequester(focusRequester)
            .onFocusChanged { isFocused = it.isFocused },
        textStyle = FreakTheme.textStyles.bodyLarge.copy(color = textPrimary),
        cursorBrush = SolidColor(accentDefault),
        singleLine = true,
        keyboardOptions = KeyboardOptions(imeAction = ImeAction.Search),
        decorationBox = { innerTextField ->
            Row(
                modifier = Modifier
                    .fillMaxWidth()
                    .background(color = bgSurface, shape = cardShape)
                    .border(
                        width = 1.dp, // could define some kind of border width in design system?
                        color = if (isFocused) accentDefault else Color.Transparent,
                        shape = cardShape
                    )
                    .padding(horizontal = spaceMd, vertical = spaceMd),
                verticalAlignment = Alignment.CenterVertically
            ) {
                Icon(
                    imageVector = Icons.Default.Search,
                    contentDescription = "Search",
                    tint = textMuted,
                    modifier = Modifier.size(spaceXl)
                )
                Spacer(modifier = Modifier.width(spaceSm))
                Box(modifier = Modifier.weight(1f)) {
                    if (query.isEmpty()) {
                        Text(
                            text = stringResource(R.string.search_placeholder),
                            style = FreakTheme.textStyles.bodyLarge,
                            color = textMuted
                        )
                    }
                    innerTextField()
                }
                if (query.isNotEmpty()) {
                    Spacer(modifier = Modifier.width(spaceSm))
                    Icon(
                        imageVector = Icons.Default.Clear,
                        contentDescription = "Clear search",
                        tint = textMuted,
                        modifier = Modifier
                            .size(spaceXl)
                            .clickable(
                                interactionSource = remember { MutableInteractionSource() },
                                indication = null,
                                onClick = onClear
                            )
                    )
                }
            }
        }
    )
}

@Preview(showBackground = true, backgroundColor = 0xFF1A1B17)
@Composable
private fun SearchBarEmptyPreview() {
    FreakTheme {
        var query by remember { mutableStateOf("") }
        SearchBar(
            query = query,
            onQueryChange = { query = it },
            onClear = { query = "" },
            modifier = Modifier.padding(spaceLg),
            focusRequester = remember { FocusRequester() }
        )
    }
}

@Preview(showBackground = true, backgroundColor = 0xFF1A1B17)
@Composable
private fun SearchBarFilledPreview() {
    FreakTheme {
        var query by remember { mutableStateOf("mar") }
        SearchBar(
            query = query,
            onQueryChange = { query = it },
            onClear = { query = "" },
            modifier = Modifier.padding(spaceLg),
            focusRequester = remember { FocusRequester() }
        )
    }
}
