package com.freak2freak.ui.theme

import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.darkColorScheme
import androidx.compose.runtime.Composable
import androidx.compose.runtime.CompositionLocalProvider

private val FreakColorScheme = darkColorScheme()

@Composable
fun FreakTheme(content: @Composable () -> Unit) {
    CompositionLocalProvider(
        LocalFreakTextStyles provides FreakTextStyles()
    ) {
        MaterialTheme(
            colorScheme = FreakColorScheme,
            content = content
        )
    }
}

object FreakTheme {
    val textStyles: FreakTextStyles
        @Composable get() = LocalFreakTextStyles.current
}
