package com.freak2freak.ui.components

import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.ui.graphics.Color
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.size
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.unit.Dp
import com.freak2freak.ui.theme.AvatarDefaultSize
import com.freak2freak.ui.theme.FreakTheme
import com.freak2freak.ui.theme.avatar1
import com.freak2freak.ui.theme.avatar2
import com.freak2freak.ui.theme.avatar3
import com.freak2freak.ui.theme.avatar4
import com.freak2freak.ui.theme.avatar5
import com.freak2freak.ui.theme.avatar6
import com.freak2freak.ui.theme.avatar7
import com.freak2freak.ui.theme.avatar8
import com.freak2freak.ui.theme.avatar9
import com.freak2freak.ui.theme.avatar10
import com.freak2freak.ui.theme.avatarShape
import com.freak2freak.ui.theme.bgBase

fun avatarColorFromString(colorKey: String): Color {
    if (colorKey.startsWith("#")) {
        return try {
            Color(android.graphics.Color.parseColor(colorKey))
        } catch (_: Exception) { avatar1 }
    }
    return when (colorKey.lowercase()) {
        "avatar1"  -> avatar1
        "avatar2"  -> avatar2
        "avatar3"  -> avatar3
        "avatar4"  -> avatar4
        "avatar5"  -> avatar5
        "avatar6"  -> avatar6
        "avatar7"  -> avatar7
        "avatar8"  -> avatar8
        "avatar9"  -> avatar9
        "avatar10" -> avatar10
        else       -> avatar1
    }
}

@Composable
fun Avatar(
    initials: String,
    avatarColor: String,
    modifier: Modifier = Modifier,
    size: Dp = AvatarDefaultSize,
    onClick: (() -> Unit)? = null
) {
    val bgColor = avatarColorFromString(avatarColor)

    Box(
        modifier = modifier
            .size(size)
            .clip(avatarShape)
            .background(bgColor)
            .then(if (onClick != null) Modifier.clickable { onClick() } else Modifier),
        contentAlignment = Alignment.Center
    ) {
        Text(
            text = initials.uppercase(),
            style = FreakTheme.textStyles.avatarLabel,
            color = bgBase,
        )
    }
}
