package com.freak2freak.ui.navigation

import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.padding
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.Home
import androidx.compose.material.icons.outlined.Home
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.NavigationBar
import androidx.compose.material3.Scaffold
import androidx.compose.material3.Surface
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
import androidx.navigation.toRoute
import com.freak2freak.ui.components.FreakBottomBar
import com.freak2freak.ui.screens.HomeScreen
import com.freak2freak.ui.screens.LoginScreen
import com.freak2freak.ui.screens.PickAFreakScreen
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

    val showBottomBar = currentDestination?.hasRoute<Routes.Login>() != true &&
            currentDestination?.hasRoute<Routes.FakeSplashScreen>() != true &&
            currentDestination?.hasRoute<Routes.PickAFreak>() != true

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
                        FreakBottomBar(
                            items = items,
                            selectedItemIndex = selectedItemIndex,
                            onItemSelected = { index ->
                                selectedItemIndex = index
                                when (index) {
                                    0 -> navController.navigate(Routes.Home())
                                    1 -> navController.navigate(Routes.PickAFreak)
                                    2 -> navController.navigate(Routes.Profile)
                                }
                            }
                        )
                    }
                }
            }
        ) { innerPadding ->
            NavHost(
                navController = navController,
                startDestination = Routes.FakeSplashScreen,
                modifier = Modifier.fillMaxSize().padding(innerPadding)
            ) {
                composable<Routes.FakeSplashScreen>{
                    SplashScreen(
                        onNavigateToLogin = {
                            navController.navigate(Routes.Login) {
                                popUpTo(Routes.FakeSplashScreen) { inclusive = true }
                            }
                        },
                        onNavigateToHome = {
                            navController.navigate(Routes.Home()) {
                                popUpTo(Routes.FakeSplashScreen) { inclusive = true }
                            }
                        }
                    )
                }
                composable<Routes.Login> {
                   LoginScreen(
                       onLoginClick = { navController.navigate(Routes.Home()) }
                   )
                }
                composable<Routes.Home> { backStackEntry ->
                    val homeRoute = backStackEntry.toRoute<Routes.Home>()

                    HomeScreen(
                        initialTab = homeRoute.initialTab,
                        onNavigateToProfile = {
                            selectedItemIndex = 2
                            navController.navigate(Routes.Profile)
                        }
                    )
                }
                composable<Routes.PickAFreak> {
                    PickAFreakScreen(onFeedbackSent = {
                        selectedItemIndex = 0
                        navController.navigate(Routes.Home(initialTab = HomeTab.GIVEN)){
                            popUpTo<Routes.Home> { inclusive = true }
                        }
                    })
                }
                composable<Routes.Profile> {
                    ProfileScreen(
                        onLogoutClick = {
                            navController.navigate(Routes.Login) {
                                popUpTo(0) { inclusive = true }
                            }
                        }
                    )
                }
            }
        }
    }
}