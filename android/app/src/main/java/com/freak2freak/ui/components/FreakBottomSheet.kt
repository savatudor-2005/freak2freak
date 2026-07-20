package com.freak2freak.ui.components

import android.widget.Toast
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.text.BasicTextField
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.automirrored.filled.KeyboardArrowLeft
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.Icon
import androidx.compose.material3.ModalBottomSheet
import androidx.compose.material3.Text
import androidx.compose.material3.rememberModalBottomSheetState
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.vector.ImageVector
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.res.vectorResource
import androidx.compose.ui.unit.dp
import com.freak2freak.R
import com.freak2freak.domain.model.FeedbackType
import com.freak2freak.domain.model.User
import com.freak2freak.ui.theme.FreakTheme
import com.freak2freak.ui.theme.accentDefault
import com.freak2freak.ui.theme.bgBase
import com.freak2freak.ui.theme.bgSurface
import com.freak2freak.ui.theme.cardShape
import com.freak2freak.ui.theme.spaceLg
import com.freak2freak.ui.theme.spaceMd
import com.freak2freak.ui.theme.spaceSm
import com.freak2freak.ui.theme.spaceXl
import com.freak2freak.ui.theme.textMuted
import com.freak2freak.ui.theme.textPrimary

@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun FreakBottomSheet(
    user: User,
    isVisible: Boolean,
    onDismiss: () -> Unit,
    onFeedbackSent: () -> Unit = {}
) {
    var message by remember { mutableStateOf("") }
    val maxChars = 1000
    var selectedType by remember { mutableStateOf(FeedbackType.KUDOS) }

    val sheetState = rememberModalBottomSheetState(skipPartiallyExpanded = true)

    val context = LocalContext.current


    if (isVisible) {
        ModalBottomSheet(
            sheetState = sheetState,
            containerColor = bgBase,
            onDismissRequest = onDismiss
        ) {
            Column(
                modifier = Modifier
                    .fillMaxWidth()
                    .padding(horizontal = spaceXl)
                    .padding(bottom = spaceXl)
            ) {
                Row(
                    verticalAlignment = Alignment.CenterVertically,
                    modifier = Modifier.fillMaxWidth()
                ) {
                    Icon(
                        imageVector = Icons.AutoMirrored.Filled.KeyboardArrowLeft,
                        contentDescription = "Back",
                        tint = textPrimary,
                        modifier = Modifier
                            .size(spaceXl)
                            .clickable { onDismiss() }
                    )
                    Spacer(modifier = Modifier.width(spaceMd))
                    Text(
                        text = stringResource(id = R.string.new_feedback),
                        style = FreakTheme.textStyles.headingLarge,
                        color = textPrimary
                    )
                }

                Spacer(modifier = Modifier.height(spaceXl))

                Text(stringResource(id = R.string.for_person_bottom_sheet), style = FreakTheme.textStyles.labelSmall, color = textMuted)

                Spacer(modifier = Modifier.height(spaceSm))

                Row(
                    modifier = Modifier
                        .fillMaxWidth()
                        .clip(cardShape)
                        .background(bgSurface)
                        .padding(spaceMd),
                    verticalAlignment = Alignment.CenterVertically
                ) {
                    Avatar(
                        initials = user.initials,
                        avatarColor = user.avatarColor
                    )
                    Spacer(modifier = Modifier.width(spaceMd))
                    Text(
                        text = user.fullName,
                        style = FreakTheme.textStyles.labelSemibold,
                        color = textPrimary
                    )
                }

                Spacer(modifier = Modifier.height(spaceXl))

                Text(stringResource(id = R.string.type_button_bottom_sheet), style = FreakTheme.textStyles.labelSmall, color = textMuted)

                Spacer(modifier = Modifier.height(spaceSm))

                Row(
                    verticalAlignment = Alignment.CenterVertically,
                    modifier = Modifier.fillMaxWidth()
                ) {
                    FreakButton(
                        text = stringResource(id = R.string.kudos_bottom_sheet),
                        onClick = { selectedType = FeedbackType.KUDOS },
                        modifier = Modifier.weight(1f),
                        containerColor = if (selectedType == FeedbackType.KUDOS) accentDefault else bgSurface,
                        contentColor = if (selectedType == FeedbackType.KUDOS) textPrimary else textMuted,
                        leadingIcon = ImageVector.vectorResource(id = R.drawable.kudosicon)
                    )
                    Spacer(modifier = Modifier.width(spaceSm))
                    FreakButton(
                        text = stringResource(id = R.string.grow_bottom_sheet),
                        onClick = { selectedType = FeedbackType.GROW},
                        modifier = Modifier.weight(1f),
                        containerColor = if (selectedType == FeedbackType.GROW) accentDefault else bgSurface,
                        contentColor = if (selectedType == FeedbackType.GROW) textPrimary else textMuted,
                        leadingIcon = ImageVector.vectorResource(id = R.drawable.growicon)
                    )
                }

                Spacer(modifier = Modifier.height(spaceXl))

                Text(stringResource(id = R.string.message_box_bottom_sheet), style = FreakTheme.textStyles.labelSmall, color = textMuted)

                Spacer(modifier = Modifier.height(spaceSm))

                Box(
                    modifier = Modifier
                        .fillMaxWidth()
                        .height(160.dp)
                        .clip(cardShape)
                        .background(bgSurface)
                        .padding(spaceLg)
                ) {
                    BasicTextField(
                        value = message,
                        onValueChange = { newText ->
                            if (newText.length <= maxChars) {
                                message = newText
                            }
                        },
                        textStyle = FreakTheme.textStyles.bodyLarge.copy(color = textPrimary),
                        modifier = Modifier.fillMaxSize()
                    )

                    if (message.isEmpty()) {
                        Text(
                            text = stringResource(id = R.string.feedback_textfield_placeholder),
                            style = FreakTheme.textStyles.bodyLarge,
                            color = textMuted
                        )
                    }
                }

                Spacer(modifier = Modifier.height(spaceSm))

                Text(
                    text = "${message.length} / $maxChars",
                    style = FreakTheme.textStyles.labelSmall,
                    color = textMuted,
                    modifier = Modifier.align(Alignment.End)
                )

                Spacer(modifier = Modifier.height(spaceXl))

                FreakButton(
                    text = stringResource(R.string.send_it_bottom_sheet),
                    onClick = {
                        Toast.makeText(context, "Feedback sent successfully",Toast.LENGTH_SHORT).show()

                        onDismiss()
                        onFeedbackSent()
                    },
                    modifier = Modifier.fillMaxWidth(),
                    icon = ImageVector.vectorResource(id = R.drawable.kudosicon)
                )
            }
        }
    }
}