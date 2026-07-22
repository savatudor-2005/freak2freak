package com.freak2freak.ui.navigation

import kotlinx.serialization.Serializable
@Serializable
enum class HomeTab{
    RECEIVED,
    GIVEN
}
sealed class Routes{
    @Serializable
    data class Home(val initialTab: HomeTab = HomeTab.RECEIVED) : Routes()
    @Serializable
    data object PickAFreak: Routes()
    @Serializable
    data object Profile: Routes()
    @Serializable
    data object Login: Routes()
    @Serializable
    data object FakeSplashScreen: Routes()
}