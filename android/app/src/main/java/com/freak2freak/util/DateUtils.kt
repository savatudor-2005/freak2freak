package com.freak2freak.util

import android.text.format.DateUtils
import java.time.Instant

fun String.toRelativeTimeString(): String {
    return try {
        val instant = Instant.parse(this)
        DateUtils.getRelativeTimeSpanString(
            instant.toEpochMilli(),
            System.currentTimeMillis(),
            DateUtils.MINUTE_IN_MILLIS,
            DateUtils.FORMAT_ABBREV_RELATIVE
        ).toString()
    } catch (e: Exception) {
        this
    }
}
