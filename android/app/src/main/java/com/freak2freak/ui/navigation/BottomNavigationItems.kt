package com.freak2freak.ui.navigation

import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.outlined.AddCircle
import androidx.compose.material.icons.outlined.Home
import androidx.compose.material.icons.outlined.Person
import com.freak2freak.ui.components.BottomNavigationItem


val bottomNavItems = listOf(
    BottomNavigationItem(Routes.Home(), Icons.Outlined.Home),
    BottomNavigationItem(Routes.PickAFreak, Icons.Outlined.AddCircle),
    BottomNavigationItem(Routes.Profile, Icons.Outlined.Person)
)