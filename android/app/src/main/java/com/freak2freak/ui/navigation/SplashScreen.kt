package com.freak2freak.ui.navigation

import androidx.compose.foundation.background
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import com.freak2freak.ui.components.FreakHeader
import com.freak2freak.ui.theme.bgBase
import kotlinx.coroutines.delay


@Composable
fun SplashScreen(
    onNavigateToLogin: () -> Unit
) {
    LaunchedEffect(Unit) {
        delay(2000L)
        onNavigateToLogin()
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