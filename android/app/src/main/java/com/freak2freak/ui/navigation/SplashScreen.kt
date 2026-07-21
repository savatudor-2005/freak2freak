package com.freak2freak.ui.navigation

import androidx.compose.foundation.background
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.LocalContext
import com.freak2freak.FreakApp
import com.freak2freak.ui.components.FreakHeader
import com.freak2freak.ui.theme.bgBase
import kotlinx.coroutines.delay
import kotlinx.coroutines.flow.first


@Composable
fun SplashScreen(
    onNavigateToLogin: () -> Unit,
    onNavigateToHome: () -> Unit,
) {
    val context = LocalContext.current
    LaunchedEffect(Unit) {
        delay(2000L)
        val app = context.applicationContext as FreakApp
        val token = app.userStore.authToken.first()
        if (token != null) onNavigateToHome() else onNavigateToLogin()
    }
    Box(
        modifier = Modifier
            .fillMaxSize()
            .background(bgBase),
        contentAlignment = Alignment.Center
    ) {
        FreakHeader()
    }
}