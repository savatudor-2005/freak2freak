package com.freak2freak.ui.screens

import android.app.Application
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.setValue
import androidx.lifecycle.AndroidViewModel
import androidx.lifecycle.viewModelScope
import com.freak2freak.FreakApp
import com.freak2freak.data.repository.AuthRepository
import kotlinx.coroutines.launch

data class ProfileUiState(
    val isLoggingOut: Boolean = false,
    val loggedOut: Boolean = false,
)

class ProfileViewModel(application: Application) : AndroidViewModel(application) {

    private val authRepository = AuthRepository(
        api = (application as FreakApp).apiService,
        userStore = application.userStore,
    )

    var uiState by mutableStateOf(ProfileUiState())
        private set

    fun logout() {
        viewModelScope.launch {
            uiState = uiState.copy(isLoggingOut = true)
            authRepository.logout()
            uiState = uiState.copy(isLoggingOut = false, loggedOut = true)
        }
    }
}
