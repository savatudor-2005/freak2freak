package com.freak2freak.ui.navigation

import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.padding
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Scaffold
import androidx.compose.material3.Surface
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.ui.Modifier
import androidx.navigation.NavDestination.Companion.hasRoute
import androidx.navigation.NavGraph.Companion.findStartDestination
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


@Composable
fun AppNavigation() {
    val navController = rememberNavController()
    val navBackStackEntry by navController.currentBackStackEntryAsState()
    val currentDestination = navBackStackEntry?.destination

    val showBottomBar = currentDestination?.hasRoute<Routes.Login>() != true &&
            currentDestination?.hasRoute<Routes.FakeSplashScreen>() != true &&
            currentDestination?.hasRoute<Routes.PickAFreak>() != true


    Surface(
        modifier = Modifier.fillMaxSize(),
        color = MaterialTheme.colorScheme.background
    ) {
        Scaffold(
            bottomBar = {
                if (showBottomBar) {
                    FreakBottomBar(
                        items = bottomNavItems,
                        currentDestination = currentDestination,
                        onItemSelected = { item ->
                            navController.navigate(item.route) {
                                popUpTo(navController.graph.findStartDestination().id) {
                                    saveState = true
                                }
                                launchSingleTop = true
                                restoreState = true
                            }
                        }
                    )
                }
            }
        ) { innerPadding ->
            NavHost(
                navController = navController,
                startDestination = Routes.FakeSplashScreen,
                modifier = Modifier
                    .fillMaxSize()
                    .padding(innerPadding)
            ) {
                composable<Routes.FakeSplashScreen> {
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
                        onLoginClick = {
                            navController.navigate(Routes.Home()) {
                                popUpTo(Routes.Login) { inclusive = true }
                            }
                        }
                    )
                }
                composable<Routes.Home> { backStackEntry ->
                    val homeRoute = backStackEntry.toRoute<Routes.Home>()

                    HomeScreen(
                        initialTab = homeRoute.initialTab,
                        onNavigateToProfile = {
                            navController.navigate(Routes.Profile)
                        }
                    )
                }
                composable<Routes.PickAFreak> {
                    PickAFreakScreen(onFeedbackSent = {
                        navController.navigate(Routes.Home(initialTab = HomeTab.GIVEN)) {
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