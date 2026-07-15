package com.freak2freak.domain.model

data class Feedback(
    val id: String,
    val author: CompactUser,
    val recipient: CompactUser,
    val type: FeedbackType,
    val message: String,
    val createdAt: String,
)

enum class FeedbackType(val label: String) {
    KUDOS("KUDOS"),
    GROW("GROW")
}
