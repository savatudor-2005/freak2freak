package com.freak2freak.ui.navigation

import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.padding
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.Home
import androidx.compose.material.icons.outlined.Home
import androidx.compose.material3.Badge
import androidx.compose.material3.BadgedBox
import androidx.compose.material3.Icon
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.NavigationBar
import androidx.compose.material3.NavigationBarItem
import androidx.compose.material3.Scaffold
import androidx.compose.material3.Surface
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.runtime.setValue
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.vector.ImageVector
import androidx.navigation.NavDestination.Companion.hasRoute
import androidx.navigation.compose.NavHost
import androidx.navigation.compose.composable
import androidx.navigation.compose.currentBackStackEntryAsState
import androidx.navigation.compose.rememberNavController
import com.freak2freak.ui.screens.HomeScreen
import com.freak2freak.ui.screens.LoginScreen
import com.freak2freak.ui.screens.NewFeedbackScreen
import com.freak2freak.ui.screens.ProfileScreen

data class BottomNavigationItem(
    val title: String,
    val selectedIcon: ImageVector,
    val unselectedIcon: ImageVector,
    val hasNews: Boolean,
    val badgeCount: Int? = null,
)


@Composable
fun AppNavigation() {
    val navController = rememberNavController()
    val navBackStackEntry by navController.currentBackStackEntryAsState()
    val currentDestination = navBackStackEntry?.destination

    val showBottomBar = currentDestination?.hasRoute<Routes.Login>() != true

    val items = listOf(
        BottomNavigationItem("Home", Icons.Filled.Home, Icons.Outlined.Home, false),
        BottomNavigationItem("Add", Icons.Filled.Home, Icons.Outlined.Home, false),
        BottomNavigationItem("Profile", Icons.Filled.Home, Icons.Outlined.Home, false)
    )

    var selectedItemIndex by rememberSaveable { mutableStateOf(0) }

    Surface(
        modifier = Modifier.fillMaxSize(),
        color = MaterialTheme.colorScheme.background
    ) {
        Scaffold(
            bottomBar = {
                if (showBottomBar) {
                    NavigationBar {
                        items.forEachIndexed { index, item ->
                            NavigationBarItem(
                                selected = selectedItemIndex == index,
                                onClick = {
                                    selectedItemIndex = index
                                    when (selectedItemIndex) {
                                        0 -> navController.navigate(Routes.Home)
                                        1 -> navController.navigate(Routes.NewFeedback)
                                        2 -> navController.navigate(Routes.Profile)
                                    }
                                },
                                label = { Text(text = item.title) },
                                icon = {
                                    BadgedBox(
                                        badge = {
                                            if (item.badgeCount != null) {
                                                Badge { Text(text = item.badgeCount.toString()) }
                                            } else if (item.hasNews) {
                                                Badge()
                                            }
                                        }
                                    ) {
                                        Icon(
                                            imageVector = if (index == selectedItemIndex) {
                                                item.selectedIcon
                                            } else item.unselectedIcon,
                                            contentDescription = item.title
                                        )
                                    }
                                }
                            )
                        }
                    }
                }
            }
        ) { innerPadding ->
            NavHost(
                navController = navController,
                startDestination = Routes.Login,
                modifier = Modifier.fillMaxSize().padding(innerPadding)
            ) {
                composable<Routes.Login> {
                   LoginScreen(
                       onLoginClick = { navController.navigate(Routes.Home) }
                   )
                }
                composable<Routes.Home> {
                    HomeScreen(
                        onNavigateToProfile = {
                            selectedItemIndex = 2
                            navController.navigate(Routes.Profile)
                        }
                    )
                }
                composable<Routes.NewFeedback> {
                    NewFeedbackScreen()
                }
                composable<Routes.Profile> {
                    ProfileScreen()
                }
            }
        }
    }
}