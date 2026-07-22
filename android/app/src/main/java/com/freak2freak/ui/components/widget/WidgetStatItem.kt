package com.freak2freak.ui.components.widget

import android.annotation.SuppressLint
import androidx.compose.ui.graphics.Color
import androidx.glance.GlanceModifier
import androidx.glance.appwidget.cornerRadius
import androidx.glance.background
import androidx.glance.layout.Alignment
import androidx.glance.layout.Column
import androidx.glance.layout.Spacer
import androidx.glance.layout.height
import androidx.glance.layout.padding
import androidx.glance.text.Text
import androidx.glance.unit.ColorProvider
import com.freak2freak.ui.theme.GlanceTextStyles
import com.freak2freak.ui.theme.bgBase
import com.freak2freak.ui.theme.radiusCard
import com.freak2freak.ui.theme.spaceLg
import com.freak2freak.ui.theme.spaceXs
import com.freak2freak.ui.theme.textSecondary

@SuppressLint("RestrictedApi")
@androidx.glance.GlanceComposable
@androidx.compose.runtime.Composable
fun WidgetStatItem(
    count: Int,
    label: String,
    countColor: Color,
    modifier: GlanceModifier = GlanceModifier,
) {
    Column(
        modifier = modifier
            .background(bgBase)
            .cornerRadius(radiusCard)
            .padding(spaceLg),
        horizontalAlignment = Alignment.CenterHorizontally
    ) {
        Text(
            text = count.toString(),
            style = GlanceTextStyles.headingLarge.copy(
                color = ColorProvider(countColor),
            ),
        )
        Spacer(modifier = GlanceModifier.height(spaceXs))
        Text(
            text = label,
            style = GlanceTextStyles.labelSmall.copy(
                color = ColorProvider(textSecondary),
            ),
            maxLines = 1,
        )
    }
}
