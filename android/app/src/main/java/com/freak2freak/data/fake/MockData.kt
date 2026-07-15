package com.freak2freak.data.fake

import com.freak2freak.domain.model.CompactUser
import com.freak2freak.domain.model.Feedback
import com.freak2freak.domain.model.FeedbackType
import com.freak2freak.domain.model.User

val mockUser = User(
    id = "u1",
    fullName = "Andrei Popescu",
    initials = "AP",
    email = "andrei@freak2freak.com",
    team = "Engineering",
    location = "Bucharest",
    avatarColor = "avatar6",
)

val mockReceivedFeedback = listOf(
    Feedback(
        id = "f1",
        author = CompactUser("u2", "Mihai Ionescu", "MI", "avatar1"),
        recipient = CompactUser("u1", "Andrei Popescu", "AP", "avatar6"),
        type = FeedbackType.KUDOS,
        message = "Great job fixing the retry bug — you saved our sprint. The way you traced it back to the exponential backoff config and added the jitter was exactly right, and documenting it in the runbook means nobody hits this again.",
        createdAt = "2 hours ago",
    ),
    Feedback(
        id = "f2",
        author = CompactUser("u3", "Raluca Dumitrescu", "RD", "avatar1"),
        recipient = CompactUser("u1", "Andrei Popescu", "AP", "avatar6"),
        type = FeedbackType.GROW,
        message = "Try to speak up earlier when the client scope changes.",
        createdAt = "Yesterday",
    ),
)

val mockGivenFeedback = listOf(
    Feedback(
        id = "f3",
        author = CompactUser("u1", "Andrei Popescu", "AP", "avatar6"),
        recipient = CompactUser("u4", "Elena Stoica", "ES", "avatar3"),
        type = FeedbackType.KUDOS,
        message = "Your design system documentation has been incredibly helpful for onboarding new devs.",
        createdAt = "3 days ago",
    ),
)
