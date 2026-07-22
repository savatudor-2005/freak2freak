package com.freak2freak.ui.components

import androidx.compose.foundation.background
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.size
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.Add
import androidx.compose.material3.Icon
import androidx.compose.material3.NavigationBar
import androidx.compose.material3.NavigationBarItem
import androidx.compose.material3.NavigationBarItemDefaults
import androidx.compose.runtime.Composable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.draw.rotate
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.unit.dp
import androidx.navigation.NavDestination
import com.freak2freak.ui.navigation.Routes
import com.freak2freak.ui.theme.AvatarDefaultSize
import com.freak2freak.ui.theme.accentDefault
import com.freak2freak.ui.theme.avatarShape
import com.freak2freak.ui.theme.bgBase
import com.freak2freak.ui.theme.textMuted
import androidx.navigation.NavDestination.Companion.hasRoute

@Composable
fun FreakBottomBar(
    items: List<BottomNavigationItem>,
    currentDestination: NavDestination?,
    onItemSelected: (BottomNavigationItem) -> Unit
) {
    NavigationBar(
        containerColor = bgBase,
    ) {
        items.forEach { item ->
            val isAddButton = item.route::class == Routes.PickAFreak::class

            NavigationBarItem(
                selected =  currentDestination?.hasRoute(item.route::class) == true,
                onClick = { onItemSelected(item) },
                alwaysShowLabel = false,
                icon = {
                    if (isAddButton) {

                        Box(
                            modifier = Modifier
                                .size(AvatarDefaultSize)
                                .rotate(12f)
                                .clip(avatarShape)
                                .background(accentDefault),
                            contentAlignment = Alignment.Center
                        ) {
                            Icon(
                                imageVector = Icons.Default.Add,
                                contentDescription = item.route::class.simpleName,
                                tint = Color.White,
                                modifier = Modifier.size(28.dp)
                            )
                        }
                    } else {
                        Icon(
                            imageVector = item.icon,
                            contentDescription = item.route::class.simpleName,
                            modifier = Modifier.size(26.dp)
                        )
                    }
                },
                colors = NavigationBarItemDefaults.colors(
                    selectedIconColor = accentDefault,
                    unselectedIconColor = textMuted,
                    indicatorColor = Color.Transparent
                )
            )
        }
    }
}
