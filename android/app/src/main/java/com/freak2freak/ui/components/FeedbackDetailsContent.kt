package com.freak2freak.ui.components

import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.width
import androidx.compose.material3.HorizontalDivider
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp
import com.freak2freak.domain.model.Feedback
import com.freak2freak.ui.theme.FreakTheme
import com.freak2freak.ui.theme.spaceLg
import com.freak2freak.ui.theme.spaceMd
import com.freak2freak.ui.theme.spaceXl
import com.freak2freak.ui.theme.spaceXs
import com.freak2freak.ui.theme.textMuted
import com.freak2freak.ui.theme.textPrimary
import com.freak2freak.ui.theme.textSecondary
import com.freak2freak.util.toRelativeTimeString

@Composable
fun FeedbackDetailsContent(
    feedback: Feedback,
    isReceivedTab: Boolean,
    modifier: Modifier = Modifier,
    onNavigateToProfile: () -> Unit = {},
) {
    val displayUser = if (isReceivedTab) feedback.author else feedback.recipient

    Column(
        modifier = modifier
            .fillMaxWidth()
            .padding(horizontal = spaceXl)
            .padding(bottom = spaceXl),
    ) {
        // Header row: avatar + name/subtitle + category tag
        Row(
            modifier = Modifier.fillMaxWidth(),
            verticalAlignment = Alignment.CenterVertically,
        ) {
            Avatar(
                initials = displayUser.initials,
                avatarColor = displayUser.avatarColor,
                size = 48.dp,
            )

            Spacer(modifier = Modifier.width(spaceMd))

            Column(
                modifier = Modifier.weight(1f),
                verticalArrangement = Arrangement.spacedBy(spaceXs),
            ) {
                Text(
                    text = displayUser.fullName,
                    style = FreakTheme.textStyles.labelSemibold,
                    color = textPrimary,
                )
                Text(
                    text = "${feedback.createdAt.toRelativeTimeString()} · ${if (isReceivedTab) "Received" else "Given"}",
                    style = FreakTheme.textStyles.bodyMedium,
                    color = textSecondary,
                )
            }

            CategoryTag(type = feedback.type)
        }

        Spacer(modifier = Modifier.height(spaceLg))


        HorizontalDivider(
            color = textMuted.copy(alpha = 0.3f),
            thickness = 1.dp,
        )

        Spacer(modifier = Modifier.height(spaceLg))

        Text(
            text = feedback.message,
            style = FreakTheme.textStyles.bodyLarge,
            color = textPrimary,
        )
    }
}
