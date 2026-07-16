package com.freak2freak.ui.components

import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.width
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.tooling.preview.Preview
import androidx.compose.ui.unit.dp
import com.freak2freak.data.fake.mockTeamMembers
import com.freak2freak.domain.model.User
import com.freak2freak.ui.theme.FreakTheme
import com.freak2freak.ui.theme.accentDefault
import com.freak2freak.ui.theme.bgSurface
import com.freak2freak.ui.theme.cardShape
import com.freak2freak.ui.theme.spaceLg
import com.freak2freak.ui.theme.spaceMd
import com.freak2freak.ui.theme.spaceSm
import com.freak2freak.ui.theme.textPrimary
import com.freak2freak.ui.theme.textSecondary

@Composable
fun FreakRow(
    user: User,
    isSelected: Boolean,
    onClick: () -> Unit,
    modifier: Modifier = Modifier
) {
    Row(
        modifier = modifier
            .fillMaxWidth()
            .clip(cardShape)
            .background(
                color = if (isSelected) accentDefault else bgSurface,
            )
            .clickable(onClick = onClick)
            .padding(horizontal = spaceLg, vertical = spaceMd),
        verticalAlignment = Alignment.CenterVertically
    ) {
        Avatar(
            initials = user.initials,
            avatarColor = user.avatarColor,
        )
        Spacer(modifier = Modifier.width(spaceMd))
        Column(modifier = Modifier.weight(1f)) {
            Text(
                text = user.fullName,
                style = FreakTheme.textStyles.labelSemibold,
                color = textPrimary
            )
            Text(
                text = "${user.team} • ${user.location}",
                style = FreakTheme.textStyles.bodyMedium,
                color = if (isSelected) textPrimary else textSecondary
            )
        }
    }
}

@Preview(showBackground = true, backgroundColor = 0xFF1A1B17)
@Composable
private fun FreakRowPreview() {
    FreakTheme {
        Column(
            modifier = Modifier.padding(spaceLg), 
            verticalArrangement = Arrangement.spacedBy(spaceSm)
        ) {
            FreakRow(
                user = mockTeamMembers[0],
                isSelected = false,
                onClick = {}
            )
            FreakRow(
                user = mockTeamMembers[1],
                isSelected = true,
                onClick = {}
            )
        }
    }
}
