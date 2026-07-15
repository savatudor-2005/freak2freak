package com.freak2freak.ui.components

import androidx.compose.foundation.background
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.unit.dp
import com.freak2freak.domain.model.FeedbackType
import com.freak2freak.ui.theme.FreakTheme
import com.freak2freak.ui.theme.accentDefault
import com.freak2freak.ui.theme.spaceSm2
import com.freak2freak.ui.theme.spaceXs
import com.freak2freak.ui.theme.bgMuted
import com.freak2freak.ui.theme.textPrimary
import com.freak2freak.ui.theme.textSecondary

@Composable
fun CategoryTag(
    type: FeedbackType,
    modifier: Modifier = Modifier,
) {
    val backgroundColor = when (type) {
        FeedbackType.KUDOS -> accentDefault
        FeedbackType.GROW -> bgMuted
    }
    val textColor = when (type) {
        FeedbackType.KUDOS -> textPrimary
        FeedbackType.GROW -> textSecondary
    }

    Box(
        modifier = modifier
            .clip(RoundedCornerShape(6.dp))
            .background(backgroundColor)
            .padding(horizontal = spaceSm2, vertical = spaceXs)
    ) {
        Text(
            text = type.label,
            style = FreakTheme.textStyles.labelSmall,
            color = textColor,
        )
    }
}
