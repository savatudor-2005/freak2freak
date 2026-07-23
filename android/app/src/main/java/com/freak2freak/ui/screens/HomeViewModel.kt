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
import com.freak2freak.domain.model.Feedback
import com.freak2freak.domain.model.FeedbackDirection
import com.freak2freak.domain.model.User
import kotlinx.coroutines.async
import kotlinx.coroutines.launch

data class HomeUiState(
    val user: User? = null,
    val receivedFeedback: List<Feedback> = emptyList(),
    val givenFeedback: List<Feedback> = emptyList(),
    val isLoading: Boolean = true,
    val error: String? = null,
    val isPaginatingReceived: Boolean = false,
    val isPaginatingGiven: Boolean = false,
    val receivedPage: Int = 1,
    val givenPage: Int = 1,
    val hasMoreReceived: Boolean = true,
    val hasMoreGiven: Boolean = true,
    val paginationError: String? = null,
)

class HomeViewModel(application: Application) : AndroidViewModel(application) {

    private val userRepository = UserRepository(
        api = (application as FreakApp).apiService,
    )

    private val feedbackRepository = FeedbackRepository(
        api = (application as FreakApp).apiService,
    )

    var uiState by mutableStateOf(HomeUiState())
        private set

    init {
        fetchHomeData()
    }

    fun fetchHomeData() {
        viewModelScope.launch {
            uiState = uiState.copy(isLoading = true, error = null)

            val userDeferred = async { userRepository.getCurrentProfile() }
            val receivedDeferred = async { feedbackRepository.getFeedback(direction = FeedbackDirection.RECEIVED) }
            val givenDeferred = async { feedbackRepository.getFeedback(direction = FeedbackDirection.GIVEN) }

            val userResult = userDeferred.await()
            val receivedResult = receivedDeferred.await()
            val givenResult = givenDeferred.await()

            val isAllSuccess = userResult.isSuccess && receivedResult.isSuccess && givenResult.isSuccess

            uiState = if (isAllSuccess) {
                val profile = userResult.getOrThrow()
                val receivedResponse = receivedResult.getOrThrow()
                val givenResponse = givenResult.getOrThrow()

                uiState.copy(
                    isLoading = false,
                    user = profile.user,
                    receivedFeedback = receivedResponse.items,
                    givenFeedback = givenResponse.items,
                    receivedPage = 1,
                    givenPage = 1,
                    hasMoreReceived = receivedResponse.items.size < receivedResponse.meta.total,
                    hasMoreGiven = givenResponse.items.size < givenResponse.meta.total,
                )
            } else {
                val errorMsg = userResult.exceptionOrNull()?.message
                    ?: receivedResult.exceptionOrNull()?.message
                    ?: givenResult.exceptionOrNull()?.message

                uiState.copy(
                    isLoading = false,
                    error = errorMsg,
                )
            }
        }
    }

    fun loadMoreFeedback(direction: FeedbackDirection) {
        val isReceived = direction == FeedbackDirection.RECEIVED

        if (isReceived) {
            if (uiState.isPaginatingReceived || !uiState.hasMoreReceived) return
        } else {
            if (uiState.isPaginatingGiven || !uiState.hasMoreGiven) return
        }

        viewModelScope.launch {
            if (isReceived) {
                uiState = uiState.copy(isPaginatingReceived = true, paginationError = null)
                val nextPage = uiState.receivedPage + 1
                val result = feedbackRepository.getFeedback(direction = FeedbackDirection.RECEIVED, page = nextPage)
                if (result.isSuccess) {
                    val response = result.getOrThrow()
                    val updatedList = uiState.receivedFeedback + response.items
                    uiState = uiState.copy(
                        isPaginatingReceived = false,
                        receivedFeedback = updatedList,
                        receivedPage = nextPage,
                        hasMoreReceived = updatedList.size < response.meta.total,
                    )
                } else {
                    uiState = uiState.copy(
                        isPaginatingReceived = false,
                        paginationError = result.exceptionOrNull()?.message,
                    )
                }
            } else {
                uiState = uiState.copy(isPaginatingGiven = true, paginationError = null)
                val nextPage = uiState.givenPage + 1
                val result = feedbackRepository.getFeedback(direction = FeedbackDirection.GIVEN, page = nextPage)
                if (result.isSuccess) {
                    val response = result.getOrThrow()
                    val updatedList = uiState.givenFeedback + response.items
                    uiState = uiState.copy(
                        isPaginatingGiven = false,
                        givenFeedback = updatedList,
                        givenPage = nextPage,
                        hasMoreGiven = updatedList.size < response.meta.total,
                    )
                } else {
                    uiState = uiState.copy(
                        isPaginatingGiven = false,
                        paginationError = result.exceptionOrNull()?.message,
                    )
                }
            }
        }
    }
}
