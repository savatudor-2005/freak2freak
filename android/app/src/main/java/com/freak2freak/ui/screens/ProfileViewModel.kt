package com.freak2freak.ui.screens

import android.app.Application
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.setValue
import androidx.lifecycle.AndroidViewModel
import androidx.lifecycle.viewModelScope
import com.freak2freak.FreakApp
import com.freak2freak.data.repository.AuthRepository
import com.freak2freak.data.repository.UserRepository
import com.freak2freak.domain.model.Stats
import com.freak2freak.domain.model.User
import kotlinx.coroutines.launch

data class ProfileUiState(
    val user: User? = null,
    val stats: Stats? = null,
    val isLoading: Boolean = true,
    val error: String? = null,
    val isLoggingOut: Boolean = false,
    val loggedOut: Boolean = false,
)

class ProfileViewModel(application: Application) : AndroidViewModel(application) {

    private val authRepository = AuthRepository(
        api = (application as FreakApp).apiService,
        userStore = application.userStore,
    )

    private val userRepository = UserRepository(
        api = (application as FreakApp).apiService,
    )

    var uiState by mutableStateOf(ProfileUiState())
        private set

    init {
        fetchProfile()
    }

    fun fetchProfile() {
        viewModelScope.launch {
            uiState = uiState.copy(isLoading = true, error = null)
            val result = userRepository.getCurrentProfile()
            uiState = if (result.isSuccess) {
                val profile = result.getOrThrow()
                uiState.copy(
                    isLoading = false,
                    user = profile.user,
                    stats = profile.stats,
                )
            } else {
                uiState.copy(
                    isLoading = false,
                    error = result.exceptionOrNull()?.message,
                )
            }
        }
    }

    fun logout() {
        viewModelScope.launch {
            uiState = uiState.copy(isLoggingOut = true)
            authRepository.logout()
            uiState = uiState.copy(isLoggingOut = false, loggedOut = true)
        }
    }
}
