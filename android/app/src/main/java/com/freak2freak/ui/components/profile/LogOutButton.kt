package com.freak2freak.ui.components.profile

import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.automirrored.filled.ExitToApp
import androidx.compose.material3.Icon
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.unit.dp
import com.freak2freak.R
import com.freak2freak.ui.theme.FreakTheme
import com.freak2freak.ui.theme.bgSurface
import com.freak2freak.ui.theme.cardShape
import com.freak2freak.ui.theme.destructive
import com.freak2freak.ui.theme.spaceLg
import com.freak2freak.ui.theme.spaceMd
import com.freak2freak.ui.theme.spaceXl

@Composable
fun LogOutButton(
    onClick: () -> Unit,
    modifier: Modifier = Modifier
) {
    Row(
        modifier = modifier
            .fillMaxWidth()
            .clip(cardShape)
            .background(bgSurface)
            .clickable { onClick() }
            .padding(vertical = spaceXl, horizontal = spaceLg),
        verticalAlignment = Alignment.CenterVertically
    ) {
        Icon(
            imageVector = Icons.AutoMirrored.Filled.ExitToApp,
            contentDescription = "Log out",
            tint = destructive,
            modifier = Modifier.size(24.dp)
        )
        Spacer(modifier = Modifier.width(spaceMd))
        Text(
            text = stringResource(R.string.log_out_button_text),
            style = FreakTheme.textStyles.buttonLabel,
            color = destructive
        )
    }
}
