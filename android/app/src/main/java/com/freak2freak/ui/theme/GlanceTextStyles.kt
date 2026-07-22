package com.freak2freak.ui.theme

import androidx.compose.ui.unit.sp
import androidx.glance.text.FontWeight
import androidx.glance.text.TextStyle

/**
 * Glance-compatible counterparts of [FreakTextStyles].
 *
 * Glance uses its own [TextStyle] type (androidx.glance.text.TextStyle)
 * which is separate from the regular Compose TextStyle. Custom fonts
 * (SpaceGrotesk, Inter) are not supported in Glance widgets, so only
 * size, weight, and color are carried over.
 */
object GlanceTextStyles {

    val headingLarge = TextStyle(
        fontSize = 28.sp,
        fontWeight = FontWeight.Bold,
    )

    val headingMedium = TextStyle(
        fontSize = 22.sp,
        fontWeight = FontWeight.Bold,
    )

    val headingSmall = TextStyle(
        fontSize = 16.sp,
        fontWeight = FontWeight.Bold,
    )

    val labelSemibold = TextStyle(
        fontSize = 15.sp,
        fontWeight = FontWeight.Medium,
    )

    val labelMedium = TextStyle(
        fontSize = 13.sp,
        fontWeight = FontWeight.Medium,
    )

    val labelSmall = TextStyle(
        fontSize = 11.sp,
        fontWeight = FontWeight.Medium,
    )

    val bodyLarge = TextStyle(
        fontSize = 14.sp,
        fontWeight = FontWeight.Normal,
    )

    val bodyMedium = TextStyle(
        fontSize = 13.sp,
        fontWeight = FontWeight.Normal,
    )
}
