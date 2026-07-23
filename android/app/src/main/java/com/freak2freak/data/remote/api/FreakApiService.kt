package com.freak2freak.data.remote.api

import com.freak2freak.domain.model.Feedback
import com.freak2freak.domain.model.FeedbackType
import com.freak2freak.domain.model.Stats
import com.freak2freak.domain.model.User
import retrofit2.http.Body
import retrofit2.http.GET
import retrofit2.http.POST
import retrofit2.http.Query

data class LoginRequest(val email: String, val password: String)
data class LoginResponse(val token: String, val user: User)

data class PaginatedResponse<T>(val items: List<T>, val meta: Meta)
data class Meta(val page: Int, val perPage: Int, val total: Int)
data class ProfileResponse(val user: User, val stats: Stats)
data class  CreateFeedbackRequest(
    val recipientId: String,
    val type: FeedbackType,
    val message: String)

interface FreakApiService {

    @POST("auth/login")
    suspend fun login(@Body request: LoginRequest): LoginResponse

    @POST("auth/logout")
    suspend fun logout()

    @GET("users/me")
    suspend fun getCurrentUser(): ProfileResponse

    @GET("feedback")
    suspend fun getFeedback(
        @Query("direction") direction: String,
        @Query("page") page: Int,
        @Query("perPage") perPage: Int
    ): PaginatedResponse<Feedback>

    @GET("users")
    suspend fun getUsers(
        @Query("page") page: Int =1,
        @Query("perPage") perPage: Int = 30
    ): PaginatedResponse<User>
    @POST("feedback")
    suspend fun sendFeedback(
        @Body request: CreateFeedbackRequest
    ): Feedback


}

