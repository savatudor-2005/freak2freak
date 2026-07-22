package com.freak2freak.domain.model

import com.google.gson.annotations.SerializedName

data class Feedback(
    val id: String,
    val author: CompactUser,
    val recipient: CompactUser,
    val type: FeedbackType,
    val message: String,
    val createdAt: String,
)

enum class FeedbackType(val label: String) {
    @SerializedName("kudos")
    KUDOS("KUDOS"),

    @SerializedName("grow")
    GROW("GROW")
}

