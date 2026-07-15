package com.freak2freak.ui.components

import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.material3.Button
import androidx.compose.material3.ButtonDefaults
import androidx.compose.material3.Icon
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.vector.ImageVector
import androidx.compose.ui.unit.dp
import com.freak2freak.ui.theme.FreakTheme
import com.freak2freak.ui.theme.accentDefault
import com.freak2freak.ui.theme.cardShape
import com.freak2freak.ui.theme.spaceLg
import com.freak2freak.ui.theme.spaceSm
import com.freak2freak.ui.theme.textPrimary

@Composable
fun FreakButton(
    text: String,
    onClick: () -> Unit,
    modifier: Modifier = Modifier,
    icon: ImageVector? = null
) {
    Button(
        onClick = onClick,
        modifier = modifier.height(56.dp),
        shape = cardShape,
        colors = ButtonDefaults.buttonColors(
            containerColor = accentDefault,
            contentColor = textPrimary
        )
    ) {
        Row(
            verticalAlignment = Alignment.CenterVertically,
            horizontalArrangement = Arrangement.Center
        ) {
            Text(
                text = text,
                style = FreakTheme.textStyles.buttonLabel
            )

            Spacer(modifier = Modifier.width(spaceLg))

            if (icon != null) {
                Spacer(modifier = Modifier.width(spaceSm))
                Icon(
                    imageVector = icon,
                    contentDescription = null,
                    modifier = Modifier.size(20.dp)
                )
            }
        }
    }
}