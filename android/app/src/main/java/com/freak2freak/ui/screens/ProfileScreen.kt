package com.freak2freak.ui.screens

import androidx.compose.foundation.background
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.width
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.lifecycle.viewmodel.compose.viewModel
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.draw.rotate
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.tooling.preview.Preview
import androidx.compose.ui.unit.dp
import com.freak2freak.R
import com.freak2freak.ui.components.Avatar
import com.freak2freak.ui.components.profile.LogOutButton
import com.freak2freak.ui.components.profile.StatCard
import com.freak2freak.ui.theme.FreakTheme
import com.freak2freak.ui.theme.accentDefault
import com.freak2freak.ui.theme.bgBase
import com.freak2freak.ui.theme.bgSurface
import com.freak2freak.ui.theme.cardShape
import com.freak2freak.ui.theme.destructive
import com.freak2freak.ui.theme.spaceLg
import com.freak2freak.ui.theme.spaceSm
import com.freak2freak.ui.theme.spaceXl
import com.freak2freak.ui.theme.textPrimary
import com.freak2freak.ui.theme.textSecondary

@Composable
fun ProfileScreen(
    onLogoutClick: () -> Unit = {},
    viewModel: ProfileViewModel = viewModel(),
) {
    val uiState = viewModel.uiState

    LaunchedEffect(uiState.loggedOut) {
        if (uiState.loggedOut) onLogoutClick()
    }
    Column(
        modifier = Modifier
            .fillMaxSize()
            .background(bgBase)
            .padding(spaceXl)
    ) {
        uiState.error?.let { errorMessage ->
            Text(
                text = errorMessage,
                style = FreakTheme.textStyles.bodyMedium,
                color = destructive,
                modifier = Modifier.padding(bottom = spaceLg)
            )
        }


        val user = uiState.user
        val stats = uiState.stats

        if (user != null && stats != null) {
            Column(
                modifier = Modifier
                    .fillMaxWidth()
                    .clip(cardShape)
                    .background(bgSurface)
                    .padding(spaceXl)
            ) {
                Row(
                    verticalAlignment = Alignment.CenterVertically
                ) {
                    Avatar(
                        initials = user.initials,
                        avatarColor = user.avatarColor,
                        size = 72.dp,
                        modifier = Modifier.rotate(4f)
                    )
                    
                    Spacer(modifier = Modifier.width(spaceLg))
                    
                    Column {
                        Text(
                            text = user.fullName,
                            style = FreakTheme.textStyles.headingMedium,
                            color = textPrimary
                        )
                        Spacer(modifier = Modifier.height(spaceSm))
                        Text(
                            text = stringResource(
                                R.string.profile_screen_team_and_location,
                                user.team,
                                user.location
                            ),
                            style = FreakTheme.textStyles.labelMedium,
                            color = textSecondary
                        )
                    }
                }
                
                Spacer(modifier = Modifier.height(spaceXl))

                Row(
                    modifier = Modifier.fillMaxWidth(),
                    horizontalArrangement = Arrangement.spacedBy(spaceSm)
                ) {
                    StatCard(
                        modifier = Modifier.weight(1f),
                        count = stats.received,
                        label = stringResource(R.string.received_card_label),
                        countColor = accentDefault
                    )
                    StatCard(
                        modifier = Modifier.weight(1f),
                        count = stats.given,
                        label = stringResource(R.string.given_card_label),
                        countColor = textPrimary
                    )
                    StatCard(
                        modifier = Modifier.weight(1f),
                        count = stats.thisWeek,
                        label = stringResource(R.string.this_week_card_label),
                        countColor = textPrimary
                    )
                }
            }
        }
        
        Spacer(modifier = Modifier.weight(1f))
        
        LogOutButton(onClick = viewModel::logout)
    }
}


@Preview(showBackground = true, backgroundColor = 0xFF1A1B17)
@Composable
fun ProfileScreenPreview() {
    FreakTheme {
        ProfileScreen()
    }
}
