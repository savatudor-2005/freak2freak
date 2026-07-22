package com.freak2freak.data.remote

import org.json.JSONObject
import retrofit2.HttpException

fun HttpException.parseErrorMessage(): String? = try {
    val body = response()?.errorBody()?.string() ?: return null
    JSONObject(body).optString("message")
} catch (_: Exception) { null }
