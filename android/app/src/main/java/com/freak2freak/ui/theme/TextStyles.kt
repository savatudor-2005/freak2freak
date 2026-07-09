package com.freak2freak.ui.theme

import androidx.compose.runtime.staticCompositionLocalOf
import androidx.compose.ui.text.TextStyle

data class FreakTextStyles(
    val headingLarge: TextStyle = TextStyle.Default,
    val headingMedium: TextStyle = TextStyle.Default,
    val headingSmall: TextStyle = TextStyle.Default,
    val labelSemibold: TextStyle = TextStyle.Default,
    val labelMedium: TextStyle = TextStyle.Default,
    val labelSmall: TextStyle = TextStyle.Default,
    val bodyLarge: TextStyle = TextStyle.Default,
    val bodyMedium: TextStyle = TextStyle.Default,
    val buttonLabel: TextStyle = TextStyle.Default,
)

val LocalFreakTextStyles = staticCompositionLocalOf { FreakTextStyles() }
