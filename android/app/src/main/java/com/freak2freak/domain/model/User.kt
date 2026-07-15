package com.freak2freak.domain.model

data class User(
    val id: String,
    val fullName: String,
    val initials: String,
    val email: String,
    val team: String,
    val location: String,
    val avatarColor: String,
)
