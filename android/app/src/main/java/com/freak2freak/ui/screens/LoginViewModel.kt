package com.freak2freak.ui.screens

import android.app.Application
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.setValue
import androidx.lifecycle.AndroidViewModel
import androidx.lifecycle.viewModelScope
import com.freak2freak.FreakApp
import com.freak2freak.data.repository.AuthRepository
import com.freak2freak.widget.ProfileStatsWidget
import androidx.glance.appwidget.updateAll
import kotlinx.coroutines.launch

data class LoginUiState(
    val isLoading: Boolean = false,
    val error: String? = null,
    val isLoggedIn: Boolean = false,
)

class LoginViewModel(application: Application) : AndroidViewModel(application) {

    private val authRepository = AuthRepository(
        api = (application as FreakApp).apiService,
        userStore = application.userStore,
    )

    var uiState by mutableStateOf(LoginUiState())
        private set

    fun login(email: String, password: String) {
        viewModelScope.launch {
            uiState = uiState.copy(isLoading = true, error = null)
            val result = authRepository.login(email, password)
            if (result.isSuccess) {
                ProfileStatsWidget().updateAll(getApplication())
                uiState = uiState.copy(isLoading = false, isLoggedIn = true)
            } else {
                uiState = uiState.copy(
                    isLoading = false,
                    error = result.exceptionOrNull()?.message ?: "Login failed",
                )
            }
        }
    }
}
