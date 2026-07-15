package com.freak2freak.ui.components

import androidx.compose.foundation.Image
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.size
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.res.painterResource
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.unit.dp
import com.freak2freak.R
import com.freak2freak.ui.theme.FreakTheme
import com.freak2freak.ui.theme.spaceSm
import com.freak2freak.ui.theme.spaceXl
import com.freak2freak.ui.theme.textPrimary
import com.freak2freak.ui.theme.textSecondary


@Composable
fun FreakHeader(
    modifier: Modifier = Modifier,
    titleText: String = "freak2freak",
    horizontalAlignment: Alignment.Horizontal = Alignment.CenterHorizontally,
    textAlign: TextAlign = TextAlign.Center,
) {
    Column(
        modifier = modifier,
        horizontalAlignment = horizontalAlignment
    ) {
        Image(
            painter = painterResource(id = R.drawable.logo),
            contentDescription = "Logo Freak2Freak",
            modifier = Modifier.size(60.dp)
        )

        Spacer(modifier = Modifier.height(spaceXl))

        Text(
            text = titleText,
            color = textPrimary,
            style = FreakTheme.textStyles.headingLarge,
            textAlign = textAlign
        )

        Spacer(modifier = Modifier.height(spaceSm))

        Text(
            text = stringResource(id = R.string.FreakHeader_subtitle),
            color = textSecondary,
            textAlign = textAlign,
            style = FreakTheme.textStyles.bodyLarge
        )
    }
}