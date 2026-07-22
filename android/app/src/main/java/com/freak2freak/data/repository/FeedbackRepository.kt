package com.freak2freak.data.repository

import com.freak2freak.data.remote.api.FreakApiService
import com.freak2freak.data.remote.api.PaginatedResponse
import com.freak2freak.data.remote.parseErrorMessage
import com.freak2freak.domain.model.Feedback
import retrofit2.HttpException

class FeedbackRepository(private val api: FreakApiService) {
    suspend fun getFeedback(
        direction: String = "received",
        page: Int = 1,
        perPage: Int = 20
    ): Result<PaginatedResponse<Feedback>> {
        return try {
            val response = api.getFeedback(direction, page, perPage)
            Result.success(response)
        } catch (e: HttpException) {
            val message = e.parseErrorMessage()
            Result.failure(Exception(message))
        } catch (e: Exception) {
            Result.failure(e)
        }
    }
}
