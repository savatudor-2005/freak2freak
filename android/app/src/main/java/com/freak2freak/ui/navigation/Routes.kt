package com.freak2freak.ui.navigation

import kotlinx.serialization.Serializable

sealed class Routes{
    @Serializable
    data object Home
    @Serializable
    data object PickAFreak
    @Serializable
    data object Profile
    @Serializable
    data object Login
    @Serializable
    data object FakeSplashScreen
}