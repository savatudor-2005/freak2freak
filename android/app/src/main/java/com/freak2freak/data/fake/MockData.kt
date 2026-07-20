package com.freak2freak.data.fake

import com.freak2freak.domain.model.CompactUser
import com.freak2freak.domain.model.Feedback
import com.freak2freak.domain.model.FeedbackType
import com.freak2freak.domain.model.Stats
import com.freak2freak.domain.model.User

val fakeStats = Stats(12, 9, 4)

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

val mockTeamMembers = listOf(
    User(
        id = "u2",
        fullName = "Ana Bogdan",
        initials = "AB",
        email = "ana.bogdan@freak2freak.com",
        team = "Frontend",
        location = "Sibiu",
        avatarColor = "avatar1",
    ),
    User(
        id = "u3",
        fullName = "Marius Cîmpean",
        initials = "MC",
        email = "marius.cimpean@freak2freak.com",
        team = "Backend",
        location = "Sibiu",
        avatarColor = "avatar2",
    ),
    User(
        id = "u4",
        fullName = "Diana Mureșan",
        initials = "DM",
        email = "diana.muresan@freak2freak.com",
        team = "Design",
        location = "Sibiu",
        avatarColor = "avatar3",
    ),
    User(
        id = "u5",
        fullName = "Flavia Ionescu",
        initials = "FI",
        email = "flavia.ionescu@freak2freak.com",
        team = "Ruby",
        location = "Cluj",
        avatarColor = "avatar4",
    ),
    User(
        id = "u6",
        fullName = "George Pavel",
        initials = "GP",
        email = "george.pavel@freak2freak.com",
        team = "Mobile",
        location = "Sibiu",
        avatarColor = "avatar5",
    ),
    User(
        id = "u7",
        fullName = "Horia Marin",
        initials = "HM",
        email = "horia.marin@freak2freak.com",
        team = "Backend",
        location = "Cluj",
        avatarColor = "avatar6",
    ),
    User(
        id = "u8",
        fullName = "Oana Marcu",
        initials = "OM",
        email = "oana.marcu@freak2freak.com",
        team = "Frontend",
        location = "Remote",
        avatarColor = "avatar1",
    ),
    User(
        id = "u9",
        fullName = "Maria Albu",
        initials = "MA",
        email = "maria.albu@freak2freak.com",
        team = "QA",
        location = "Sibiu",
        avatarColor = "avatar2",
    )
)
