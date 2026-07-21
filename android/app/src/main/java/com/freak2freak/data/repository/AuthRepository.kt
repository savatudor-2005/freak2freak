package com.freak2freak.data.repository

import com.freak2freak.data.datastore.UserStore
import com.freak2freak.data.remote.api.FreakApiService
import com.freak2freak.data.remote.api.LoginRequest
import org.json.JSONObject
import retrofit2.HttpException

class AuthRepository(
    private val api: FreakApiService,
    private val userStore: UserStore,
) {
    suspend fun login(email: String, password: String): Result<Unit> {
        return try {
            val response = api.login(LoginRequest(email, password))
            userStore.saveAuthToken(response.token)
            Result.success(Unit)
        } catch (e: HttpException) {
            val message = parseErrorMessage(e) ?: "Login failed"
            Result.failure(Exception(message))
        } catch (e: Exception) {
            Result.failure(e)
        }
    }

    suspend fun logout() {
        try {
            api.logout()
        } catch (_: Exception) {
        } finally {
            userStore.clearAuthToken()
        }
    }

    private fun parseErrorMessage(e: HttpException): String? = try {
        val body = e.response()?.errorBody()?.string() ?: return null
        JSONObject(body).optString("message")
    } catch (_: Exception) { null }
}
