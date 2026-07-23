package com.freak2freak.data.repository

import com.freak2freak.data.remote.api.FreakApiService
import com.freak2freak.data.remote.api.PaginatedResponse
import com.freak2freak.data.remote.api.ProfileResponse
import com.freak2freak.data.remote.parseErrorMessage
import com.freak2freak.domain.model.User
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

    suspend fun getUsers(
        page: Int = 1,
        perPage: Int = 30
    ): Result<PaginatedResponse<User>> {
        return try {
            val response = api.getUsers(page, perPage)
            Result.success(response)
        } catch (e: HttpException) {
            val message = e.parseErrorMessage()
            Result.failure(Exception(message))
        } catch (e: Exception) {
            Result.failure(e)
        }
    }
}
