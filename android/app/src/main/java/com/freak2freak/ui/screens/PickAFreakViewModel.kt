package com.freak2freak.ui.screens

import android.app.Application
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.setValue
import androidx.lifecycle.AndroidViewModel
import androidx.lifecycle.viewModelScope
import com.freak2freak.FreakApp
import com.freak2freak.data.repository.FeedbackRepository
import com.freak2freak.data.repository.UserRepository
import com.freak2freak.domain.model.FeedbackType
import com.freak2freak.domain.model.User
import kotlinx.coroutines.launch

data class PickAFreakUiState(
    val isLoading: Boolean = false,
    val error: String? = null,
    val allUsers: List<User> = emptyList(),
    val feedbackSentSuccessfully: Boolean = false
)

class PickAFreakViewModel(application: Application) : AndroidViewModel(application) {

    private val userRepository = UserRepository(
        api = (application as FreakApp).apiService
    )

    private val feedbackRepository = FeedbackRepository(
        api = (application as FreakApp).apiService
    )

    var uiState by mutableStateOf(PickAFreakUiState())
        private set

    init {
        loadTeamMembers()
    }

    private fun loadTeamMembers() {
        viewModelScope.launch {
            uiState = uiState.copy(isLoading = true, error = null)

            val result = userRepository.getUsers(page = 1, perPage = 30)

            uiState = if (result.isSuccess) {
                val users = result.getOrNull()?.items ?: emptyList()
                uiState.copy(
                    isLoading = false,
                    allUsers = users,
                )
            } else {
                uiState.copy(
                    isLoading = false,
                    error = result.exceptionOrNull()?.message
                )
            }
        }
    }
    fun sendFeedback(recipientId: String, type: FeedbackType, message: String) {
        viewModelScope.launch {
            uiState = uiState.copy(error = null, feedbackSentSuccessfully = false)

            val result = feedbackRepository.sendFeedback(recipientId, type, message)

            uiState = if (result.isSuccess) {
                uiState.copy(feedbackSentSuccessfully = true)
            } else {
                uiState.copy(error = result.exceptionOrNull()?.message)
            }
        }
    }

    fun resetFeedbackState() {
        uiState = uiState.copy(feedbackSentSuccessfully = false)
    }
}