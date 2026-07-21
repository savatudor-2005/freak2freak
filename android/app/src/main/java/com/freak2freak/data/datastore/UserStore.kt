package com.freak2freak.data.datastore

import android.content.Context
import androidx.datastore.core.DataStore
import androidx.datastore.preferences.core.Preferences
import androidx.datastore.preferences.core.edit
import androidx.datastore.preferences.core.stringPreferencesKey
import androidx.datastore.preferences.preferencesDataStore
import kotlinx.coroutines.flow.Flow
import kotlinx.coroutines.flow.map

class UserStore(private val context: Context) {

    val authToken: Flow<String?> = context.dataStore.data.map { preferences ->
        preferences[AUTH_TOKEN_KEY]
    }

    suspend fun saveAuthToken(token: String) {
        context.dataStore.edit { it[AUTH_TOKEN_KEY] = token }
    }

    suspend fun clearAuthToken() {
        context.dataStore.edit { it.remove(AUTH_TOKEN_KEY) }
    }

    companion object {
        private val Context.dataStore: DataStore<Preferences>
            by preferencesDataStore(name = "user_store")
        private val AUTH_TOKEN_KEY = stringPreferencesKey("auth_token")
    }
}
