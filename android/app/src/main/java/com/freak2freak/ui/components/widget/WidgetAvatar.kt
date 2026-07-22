package com.freak2freak.ui.components.widget

import androidx.compose.ui.graphics.Color
import androidx.glance.GlanceModifier
import androidx.glance.appwidget.cornerRadius
import androidx.glance.background
import androidx.glance.layout.Alignment
import androidx.glance.layout.Box
import androidx.glance.layout.size
import androidx.glance.text.Text
import androidx.glance.unit.ColorProvider
import com.freak2freak.ui.theme.AvatarDefaultSize
import com.freak2freak.ui.theme.GlanceTextStyles
import com.freak2freak.ui.theme.bgBase
import com.freak2freak.ui.theme.radiusAvatar

@androidx.glance.GlanceComposable
@androidx.compose.runtime.Composable
fun WidgetAvatar(
    initials: String,
    avatarColor: Color,
    modifier: GlanceModifier = GlanceModifier
) {
    Box(
        modifier = modifier
            .size(AvatarDefaultSize)
            .background(avatarColor)
            .cornerRadius(radiusAvatar),
        contentAlignment = Alignment.Center
    ) {
        Text(
            text = initials.uppercase(),
            style = GlanceTextStyles.labelSemibold.copy(
                color = ColorProvider(bgBase)
            )
        )
    }
}
