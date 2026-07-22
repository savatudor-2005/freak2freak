package com.freak2freak.data.repository

import com.freak2freak.data.remote.api.FreakApiService
import com.freak2freak.data.remote.api.ProfileResponse
import com.freak2freak.data.remote.parseErrorMessage
import retrofit2.HttpException

class UserRepository(private val api: FreakApiService) {
    suspend fun getCurrentProfile(): Result<ProfileResponse> {
        return try {
            val response = api.getCurrentUser()
            Result.success(response)
        } catch (e: HttpException) {
            val message = e.parseErrorMessage()
            Result.failure(Exception(message))
        } catch (e: Exception) {
            Result.failure(e)
        }
    }
}
