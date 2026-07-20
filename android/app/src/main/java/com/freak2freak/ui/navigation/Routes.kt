package com.freak2freak.ui.navigation

import kotlinx.serialization.Serializable

enum class HomeTab{
    RECEIVED,
    GIVEN
}
sealed class Routes{
    @Serializable
    data class Home(val initialTab: HomeTab = HomeTab.RECEIVED)
    @Serializable
    data object PickAFreak
    @Serializable
    data object Profile
    @Serializable
    data object Login
    @Serializable
    data object FakeSplashScreen
}