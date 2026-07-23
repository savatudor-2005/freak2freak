package com.freak2freak.ui.screens

import androidx.compose.foundation.gestures.detectTapGestures
import android.widget.Toast
import androidx.compose.animation.AnimatedVisibility
import androidx.compose.foundation.background
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.lazy.rememberLazyListState
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.automirrored.filled.ArrowForward
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Modifier
import androidx.compose.ui.focus.FocusRequester
import androidx.compose.ui.tooling.preview.Preview
import androidx.compose.animation.AnimatedVisibility
import androidx.compose.foundation.lazy.rememberLazyListState
import androidx.compose.ui.input.pointer.pointerInput
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.platform.LocalFocusManager
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.tooling.preview.Preview
import androidx.lifecycle.viewmodel.compose.viewModel
import com.freak2freak.R
import com.freak2freak.domain.model.User
import com.freak2freak.ui.components.FreakBottomSheet
import com.freak2freak.ui.components.FreakButton
import com.freak2freak.ui.components.FreakRow
import com.freak2freak.ui.components.SearchBar
import com.freak2freak.ui.theme.FreakTheme
import com.freak2freak.ui.theme.bgBase
import com.freak2freak.ui.theme.spaceLg
import com.freak2freak.ui.theme.spaceMd
import com.freak2freak.ui.theme.spaceXl
import com.freak2freak.ui.theme.textMuted
import com.freak2freak.ui.theme.textPrimary

@Composable
fun PickAFreakScreen(
    onFeedbackSent: () -> Unit
) {
    val viewModel: PickAFreakViewModel = viewModel()
    val uiState = viewModel.uiState

    val allUsers = uiState.allUsers

    var query by remember { mutableStateOf("") }
    var selectedMember by remember { mutableStateOf<User?>(null) }
    val focusRequester = remember { FocusRequester() }
    val focusManager = LocalFocusManager.current
    val listState = rememberLazyListState()
    val context = LocalContext.current
    var showBottomSheet by remember { mutableStateOf(false) }

    LaunchedEffect(uiState.feedbackSentSuccessfully) {
        if (uiState.feedbackSentSuccessfully) {
            Toast.makeText(context, "Feedback sent successfully", Toast.LENGTH_SHORT).show()
            showBottomSheet = false
            selectedMember = null
            onFeedbackSent()

            viewModel.resetFeedbackState()
        }
    }

    LaunchedEffect(uiState.error) {
        uiState.error?.let { eroare ->
            Toast.makeText(context, "Eroare server: $eroare", Toast.LENGTH_LONG).show()
        }
    }

    val filteredMembers = remember(query, allUsers) {
        if (query.isBlank()) {
            allUsers
        } else {
            allUsers.filter { it.fullName.contains(query, ignoreCase = true) }
        }
    }

    LaunchedEffect(Unit) {
        focusRequester.requestFocus()
    }

    LaunchedEffect(listState.isScrollInProgress) {
        if (listState.isScrollInProgress) {
            focusManager.clearFocus()
        }
    }
    Box(
        modifier = Modifier
            .fillMaxSize()
            .pointerInput(Unit) {
                detectTapGestures(onTap = {
                    focusManager.clearFocus()
                })
            }
    ) {
        Column(
            modifier = Modifier
                .fillMaxSize()
                .background(color = bgBase)
                .padding(spaceXl)
        ) {
            Spacer(modifier = Modifier.height(spaceXl))

            Text(
                text = stringResource(R.string.pickafreak_screen_heading),
                style = FreakTheme.textStyles.headingLarge,
                color = textPrimary
            )

            Spacer(modifier = Modifier.height(spaceXl))

            SearchBar(
                query = query,
                onQueryChange = { query = it },
                onClear = { query = "" },
                focusRequester = focusRequester
            )

            Spacer(modifier = Modifier.height(spaceXl))

            val headerText = if (query.isBlank()) {
                stringResource(R.string.blank_pickafreak_query_text, allUsers.size)
            } else {
                stringResource(R.string.pickafreak_query_results_text, filteredMembers.size)
            }

            Text(
                text = headerText,
                style = FreakTheme.textStyles.labelSemibold,
                color = textMuted
            )

            Spacer(modifier = Modifier.height(spaceLg))

            LazyColumn(
                state = listState,
                modifier = Modifier.weight(1f).fillMaxWidth()
            ) {
                items(filteredMembers) { user ->
                    FreakRow(
                        user = user,
                        isSelected = user.id == selectedMember?.id,
                        onClick = {
                            selectedMember = if (selectedMember?.id == user.id) {
                                null
                            } else {
                                user
                            }
                            focusManager.clearFocus()
                        },
                        modifier = Modifier.padding(bottom = spaceMd)
                    )
                }
            }

            AnimatedVisibility(visible = selectedMember != null) {
                Column {
                    Spacer(modifier = Modifier.height(spaceLg))

                    val firstName = selectedMember?.fullName?.substringBefore(" ") ?: ""
                    FreakButton(
                        text = stringResource(R.string.continue_with_freak_button_text, firstName),
                        onClick = { showBottomSheet = true },
                        modifier = Modifier.fillMaxWidth(),
                        icon = Icons.AutoMirrored.Filled.ArrowForward
                    )
                }
            }
        }
        selectedMember?.let { member ->
            FreakBottomSheet(
                user = member,
                isVisible = showBottomSheet,
                onDismiss = { showBottomSheet = false },
                onSendFeedback = { feedbackType, textMessage ->
                    viewModel.sendFeedback(member.id, feedbackType, textMessage)
                }
            )
        }
    }
}

@Preview(showBackground = true, backgroundColor = 0xFF1A1B17)
@Composable
private fun PickAFreakScreenPreview() {
    FreakTheme {
        PickAFreakScreen(
            onFeedbackSent = { }
        )
    }
}