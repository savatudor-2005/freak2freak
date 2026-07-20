package com.freak2freak.ui.components.profile

import androidx.compose.foundation.background
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.text.style.TextOverflow
import com.freak2freak.ui.theme.FreakTheme
import com.freak2freak.ui.theme.bgBase
import com.freak2freak.ui.theme.cardShape
import com.freak2freak.ui.theme.spaceLg
import com.freak2freak.ui.theme.spaceXs
import com.freak2freak.ui.theme.textSecondary

@Composable
fun StatCard(
    modifier: Modifier = Modifier,
    count: Int,
    label: String,
    countColor: Color
) {
    Column(
        modifier = modifier
            .clip(cardShape)
            .background(bgBase)
            .padding(spaceLg)
    ) {
        Text(
            text = count.toString(),
            style = FreakTheme.textStyles.headingLarge,
            color = countColor
        )
        Spacer(modifier = Modifier.height(spaceXs))
        Text(
            text = label,
            style = FreakTheme.textStyles.labelSmall,
            color = textSecondary,
            maxLines = 1, //Limits accessibility, could implement equal height cards in the future
            overflow = TextOverflow.Ellipsis
        )
    }
}
