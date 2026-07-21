package com.freak2freak

import android.app.Application
import com.freak2freak.data.datastore.UserStore
import com.freak2freak.data.remote.AuthInterceptor
import com.freak2freak.data.remote.RetrofitClient
import com.freak2freak.data.remote.api.FreakApiService

class FreakApp : Application() {

    lateinit var userStore: UserStore
        private set

    lateinit var apiService: FreakApiService
        private set

    override fun onCreate() {
        super.onCreate()
        userStore  = UserStore(this)
        apiService = RetrofitClient.create(AuthInterceptor(userStore))
    }
}
