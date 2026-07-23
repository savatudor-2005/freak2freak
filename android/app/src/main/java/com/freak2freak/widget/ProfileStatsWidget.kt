package com.freak2freak.widget

import android.annotation.SuppressLint
import android.content.Context
import android.content.Intent
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.unit.dp
import androidx.glance.GlanceId
import androidx.glance.GlanceModifier
import androidx.glance.action.clickable
import androidx.glance.appwidget.GlanceAppWidget
import androidx.glance.appwidget.action.actionStartActivity
import androidx.glance.appwidget.cornerRadius
import androidx.glance.appwidget.provideContent
import androidx.glance.background
import androidx.glance.layout.Alignment
import androidx.glance.layout.Box
import androidx.glance.layout.Column
import androidx.glance.layout.Row
import androidx.glance.layout.Spacer
import androidx.glance.layout.fillMaxSize
import androidx.glance.layout.fillMaxWidth
import androidx.glance.layout.padding
import androidx.glance.layout.width
import androidx.glance.preview.ExperimentalGlancePreviewApi
import androidx.glance.preview.Preview
import androidx.glance.text.Text
import androidx.glance.unit.ColorProvider
import com.freak2freak.FreakApp
import com.freak2freak.MainActivity
import com.freak2freak.data.repository.UserRepository
import com.freak2freak.ui.components.avatarColorFromString
import com.freak2freak.ui.components.widget.WidgetAvatar
import com.freak2freak.ui.components.widget.WidgetStatItem
import com.freak2freak.ui.theme.GlanceTextStyles
import com.freak2freak.ui.theme.accentDefault
import com.freak2freak.ui.theme.bgSurface
import com.freak2freak.ui.theme.destructive
import com.freak2freak.ui.theme.radiusCard
import com.freak2freak.ui.theme.spaceLg
import com.freak2freak.ui.theme.spaceSm
import com.freak2freak.ui.theme.textPrimary

class ProfileStatsWidget : GlanceAppWidget() {

    override suspend fun provideGlance(context: Context, id: GlanceId) {
        val launchIntent = Intent(context, MainActivity::class.java)

        val apiService = (context.applicationContext as FreakApp).apiService
        val userRepository = UserRepository(api = apiService)
        val profileResult = userRepository.getCurrentProfile()

        if (profileResult.isSuccess) {
            val profile = profileResult.getOrThrow()
            val user = profile.user
            val stats = profile.stats
            val initials = user.initials
            val avatarColor = avatarColorFromString(user.avatarColor)
            val receivedLabel = context.getString(com.freak2freak.R.string.received_card_label)
            val givenLabel = context.getString(com.freak2freak.R.string.given_card_label)
            val thisWeekLabel = context.getString(com.freak2freak.R.string.this_week_card_label)
            val title = context.getString(com.freak2freak.R.string.feedback_overview_widget_title)

            provideContent {
                WidgetContent(
                    title = title,
                    initials = initials,
                    avatarColor = avatarColor,
                    received = stats.received,
                    given = stats.given,
                    thisWeek = stats.thisWeek,
                    receivedLabel = receivedLabel,
                    givenLabel = givenLabel,
                    thisWeekLabel = thisWeekLabel,
                    launchIntent = launchIntent,
                )
            }
        } else {
            val errorMessage = profileResult.exceptionOrNull()?.message.orEmpty()
            provideContent {
                WidgetErrorContent(
                    errorMessage = errorMessage,
                    launchIntent = launchIntent,
                )
            }
        }
    }
}

@SuppressLint("RestrictedApi")
@androidx.glance.GlanceComposable
@androidx.compose.runtime.Composable
private fun WidgetContent(
    title: String,
    initials: String,
    avatarColor: Color,
    received: Int,
    given: Int,
    thisWeek: Int,
    receivedLabel: String,
    givenLabel: String,
    thisWeekLabel: String,
    launchIntent: Intent,
) {
    Box(
        modifier = GlanceModifier
            .fillMaxSize()
            .background(bgSurface)
            .cornerRadius(radiusCard)
            .clickable(actionStartActivity(launchIntent))
            .padding(spaceLg),
    ) {
        Column(
            modifier = GlanceModifier.fillMaxSize(),
        ) {
            // Header Row
            Row(
                modifier = GlanceModifier.fillMaxWidth(),
                verticalAlignment = Alignment.CenterVertically
            ) {
                Text(
                    text = title,
                    style = GlanceTextStyles.headingSmall.copy(
                        color = ColorProvider(textPrimary)
                    )
                )

                Spacer(modifier = GlanceModifier.defaultWeight())

                WidgetAvatar(
                    initials = initials,
                    avatarColor = avatarColor
                )
            }
            
            Spacer(modifier = GlanceModifier.defaultWeight())

            // Stats row
            Row(
                modifier = GlanceModifier.fillMaxWidth(),
            ) {
                WidgetStatItem(
                    count = received,
                    label = receivedLabel,
                    countColor = accentDefault,
                    modifier = GlanceModifier.defaultWeight(),
                )
                Spacer(modifier = GlanceModifier.width(spaceSm))
                WidgetStatItem(
                    count = given,
                    label = givenLabel,
                    countColor = textPrimary,
                    modifier = GlanceModifier.defaultWeight(),
                )
                Spacer(modifier = GlanceModifier.width(spaceSm))
                WidgetStatItem(
                    count = thisWeek,
                    label = thisWeekLabel,
                    countColor = textPrimary,
                    modifier = GlanceModifier.defaultWeight(),
                )
            }
        }
    }
}

@SuppressLint("RestrictedApi")
@androidx.glance.GlanceComposable
@androidx.compose.runtime.Composable
private fun WidgetErrorContent(
    errorMessage: String,
    launchIntent: Intent,
) {
    Box(
        modifier = GlanceModifier
            .fillMaxSize()
            .background(bgSurface)
            .cornerRadius(radiusCard)
            .clickable(actionStartActivity(launchIntent))
            .padding(spaceLg),
        contentAlignment = Alignment.Center,
    ) {
        Text(
            text = errorMessage,
            style = GlanceTextStyles.bodyMedium.copy(
                color = ColorProvider(destructive)
            )
        )
    }
}

@OptIn(ExperimentalGlancePreviewApi::class)
@Preview(widthDp = 320, heightDp = 200)
@androidx.compose.runtime.Composable
fun ProfileStatsWidgetPreview() {
    WidgetContent(
        title = "Feedback Overview",
        initials = "AP",
        avatarColor = avatarColorFromString("avatar6"),
        received = 12,
        given = 9,
        thisWeek = 4,
        receivedLabel = "received",
        givenLabel = "given",
        thisWeekLabel = "this week",
        launchIntent = Intent()
    )
}
