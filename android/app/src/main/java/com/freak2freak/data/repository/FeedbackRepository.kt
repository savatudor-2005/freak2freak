package com.freak2freak.data.repository

import com.freak2freak.data.remote.api.FreakApiService
import com.freak2freak.data.remote.api.PaginatedResponse
import com.freak2freak.data.remote.api.CreateFeedbackRequest
import com.freak2freak.data.remote.parseErrorMessage
import com.freak2freak.domain.model.Feedback
import com.freak2freak.domain.model.FeedbackDirection
import com.freak2freak.domain.model.FeedbackType
import retrofit2.HttpException

class FeedbackRepository(private val api: FreakApiService) {
    suspend fun getFeedback(
        direction: FeedbackDirection = FeedbackDirection.RECEIVED,
        page: Int = 1,
        perPage: Int = 7
    ): Result<PaginatedResponse<Feedback>> {
        return try {
            val response = api.getFeedback(direction.value, page, perPage)
            Result.success(response)
        } catch (e: HttpException) {
            val message = e.parseErrorMessage()
            Result.failure(Exception(message))
        } catch (e: Exception) {
            Result.failure(e)
        }
    }

    suspend fun sendFeedback(
        recipientId: String,
        type: FeedbackType,
        message: String
    ): Result<Feedback>{
        return try {
            val request = CreateFeedbackRequest(recipientId, type, message)
            val response = api.sendFeedback(request)
            Result.success(response)
        } catch (e: HttpException) {
            val errorMessage = e.parseErrorMessage()
            Result.failure(Exception(errorMessage))
        } catch(e: Exception){
            Result.failure(e)
        }
    }
}
