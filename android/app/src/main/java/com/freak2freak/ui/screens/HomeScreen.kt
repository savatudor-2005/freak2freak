package com.freak2freak.ui.screens

import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxHeight
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.lazy.itemsIndexed
import androidx.compose.material3.CircularProgressIndicator
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.HorizontalDivider
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.ModalBottomSheet
import androidx.compose.material3.SecondaryScrollableTabRow
import androidx.compose.material3.Surface
import androidx.compose.material3.Tab
import androidx.compose.material3.TabRowDefaults
import androidx.compose.material3.Text
import androidx.compose.material3.rememberModalBottomSheetState
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.tooling.preview.Preview
import androidx.compose.ui.unit.dp
import androidx.lifecycle.viewmodel.compose.viewModel
import com.freak2freak.domain.model.Feedback
import com.freak2freak.domain.model.FeedbackDirection
import com.freak2freak.domain.model.User
import com.freak2freak.ui.components.Avatar
import com.freak2freak.ui.components.CategoryTag
import com.freak2freak.ui.components.FeedbackDetailsContent
import com.freak2freak.ui.components.LoadingSpinner
import com.freak2freak.ui.navigation.HomeTab
import com.freak2freak.ui.theme.FreakTheme
import com.freak2freak.ui.theme.accentDefault
import com.freak2freak.ui.theme.bgSurface
import com.freak2freak.ui.theme.cardShape
import com.freak2freak.ui.theme.destructive
import com.freak2freak.ui.theme.pillShape
import com.freak2freak.ui.theme.scrim
import com.freak2freak.ui.theme.sheetShape
import com.freak2freak.ui.theme.spaceLg
import com.freak2freak.ui.theme.spaceMd
import com.freak2freak.ui.theme.spaceSm
import com.freak2freak.ui.theme.spaceXl
import com.freak2freak.ui.theme.spaceXs
import com.freak2freak.ui.theme.textMuted
import com.freak2freak.ui.theme.textPrimary
import com.freak2freak.ui.theme.textSecondary
import com.freak2freak.util.toRelativeTimeString
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale

@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun HomeScreen(
    initialTab: HomeTab = HomeTab.RECEIVED,
    onNavigateToProfile: () -> Unit = {},
    viewModel: HomeViewModel = viewModel(),
) {
    val uiState = viewModel.uiState

    var selectedTab by remember { mutableStateOf(initialTab) }
    var selectedFeedback by remember { mutableStateOf<Feedback?>(null) }
    val sheetState = rememberModalBottomSheetState(skipPartiallyExpanded = true)

    val tabs = listOf("Received", "Given")

    Surface(
        modifier = Modifier.fillMaxSize(),
        color = MaterialTheme.colorScheme.background,
    ) {
        Column(
            modifier = Modifier
                .fillMaxSize()
                .padding(horizontal = spaceXl),
        ) {
            Spacer(modifier = Modifier.height(spaceXl))

            uiState.error?.let { errorMessage ->
                Text(
                    text = errorMessage,
                    style = FreakTheme.textStyles.bodyMedium,
                    color = destructive,
                    modifier = Modifier.padding(bottom = spaceSm)
                )
            }

            uiState.user?.let { currentUser ->
                TopSection(
                    user = currentUser,
                    onNavigateToProfile = onNavigateToProfile
                )

                Spacer(modifier = Modifier.height(spaceXl))
            }

            FeedbackTabRow(
                tabs = tabs,
                selectedIndex = selectedTab.ordinal,
                onTabSelected = { selectedTab = HomeTab.entries[it] },
            )

            Spacer(modifier = Modifier.height(spaceLg))

            val isReceivedTab = selectedTab == HomeTab.RECEIVED
            val items = if (isReceivedTab) uiState.receivedFeedback else uiState.givenFeedback
            val isPaginating = if (isReceivedTab) uiState.isPaginatingReceived else uiState.isPaginatingGiven

            if (uiState.isLoading) {
                LoadingSpinner(modifier = Modifier.fillMaxSize())
            } else {
                LazyColumn(
                    verticalArrangement = Arrangement.spacedBy(spaceMd),
                ) {
                    itemsIndexed(items, key = { _, feedback -> feedback.id }) { index, feedback ->
                        if (index >= items.size - 1) {
                            LaunchedEffect(items.size) {
                                viewModel.loadMoreFeedback(
                                    if (isReceivedTab) FeedbackDirection.RECEIVED else FeedbackDirection.GIVEN
                                )
                            }
                        }

                        FeedbackCard(
                            feedback = feedback,
                            isReceivedTab = isReceivedTab,
                            onCardClick = { selectedFeedback = feedback },
                        )
                    }

                    if (isPaginating) {
                        item {
                            LoadingSpinner(
                                modifier = Modifier
                                    .fillMaxWidth()
                                    .padding(spaceMd),
                                size = 24.dp,
                            )
                        }
                    }
                }
            }
        }

        selectedFeedback?.let { feedback ->

            ModalBottomSheet(
                onDismissRequest = { selectedFeedback = null },
                sheetState = sheetState,
                containerColor = bgSurface,
                scrimColor = scrim,
                shape = sheetShape,
                dragHandle = null,
            ) {
                Column(
                    modifier = Modifier
                        .fillMaxWidth()
                        .fillMaxHeight(0.66f),
                    horizontalAlignment = Alignment.CenterHorizontally,
                ) {
                    Spacer(modifier = Modifier.height(spaceLg))

                    Box(
                        modifier = Modifier
                            .width(32.dp)
                            .height(4.dp)
                            .background(
                                color = textMuted.copy(alpha = 0.4f),
                                shape = pillShape,
                            ),
                    )

                    Spacer(modifier = Modifier.height(spaceLg))

                    FeedbackDetailsContent(
                        feedback = feedback,
                        isReceivedTab = selectedTab == HomeTab.RECEIVED,
                        onNavigateToProfile = onNavigateToProfile,
                    )
                }
            }
        }

    }
}

@Composable
private fun TopSection(
    user: User,
    onNavigateToProfile: () -> Unit = {}
) {
    val currentDate = remember {
        SimpleDateFormat("EEEE, MMM d", Locale.getDefault()).format(Date())
    }

    Row(
        modifier = Modifier.fillMaxWidth(),
        horizontalArrangement = Arrangement.SpaceBetween,
        verticalAlignment = Alignment.Top,
    ) {
        Column {
            Text(
                text = currentDate,
                style = FreakTheme.textStyles.bodyMedium,
                color = textSecondary,
            )
            Spacer(modifier = Modifier.height(spaceXs))
            Text(
                text = "Hey ${user.fullName.split(" ").first()}",
                style = FreakTheme.textStyles.headingLarge,
                color = textPrimary,
            )
        }

        Avatar(
            initials = user.initials,
            avatarColor = user.avatarColor,
            size = 44.dp,
            onClick = onNavigateToProfile,
        )
    }
}

// Tab Row

@Composable
private fun FeedbackTabRow(
    tabs: List<String>,
    selectedIndex: Int,
    onTabSelected: (Int) -> Unit,
) {
    SecondaryScrollableTabRow(
        selectedTabIndex = selectedIndex,
        containerColor = Color.Transparent,
        contentColor = textPrimary,
        edgePadding = 0.dp,
        indicator = {
            TabRowDefaults.SecondaryIndicator(
                modifier = Modifier.tabIndicatorOffset(selectedIndex),
                color = accentDefault,
            )
        },
        divider = {
            HorizontalDivider(color = textMuted.copy(alpha = 0.3f), thickness = 1.dp)
        },
    ) {
        tabs.forEachIndexed { index, title ->
            Tab(
                selected = selectedIndex == index,
                onClick = { onTabSelected(index) }
            ) {
                Text(
                    text = title,
                    style = FreakTheme.textStyles.labelSemibold,
                    color = if (selectedIndex == index) textPrimary else textMuted,
                    modifier = Modifier.padding(horizontal = spaceLg, vertical = 14.dp)
                )
            }
        }
    }
}

// Feedback Card

@Composable
private fun FeedbackCard(
    feedback: Feedback,
    isReceivedTab: Boolean,
    onCardClick: () -> Unit = {},
    modifier: Modifier = Modifier,
) {
    val expandedMaxLines = 4
    var isExpanded by remember { mutableStateOf(false) }
    var hasOverflow by remember { mutableStateOf(false) }
    val displayUser = if (isReceivedTab) feedback.author else feedback.recipient

    Column(
        modifier = modifier
            .fillMaxWidth()
            .background(bgSurface, cardShape)
            .clickable { onCardClick() }
            .padding(spaceLg),
    ) {
        // Header row: avatar + name/time + category tag
        Row(
            modifier = Modifier.fillMaxWidth(),
            verticalAlignment = Alignment.CenterVertically,
        ) {
            Avatar(
                initials = displayUser.initials,
                avatarColor = displayUser.avatarColor,
                size = 40.dp,
            )

            Spacer(modifier = Modifier.width(spaceMd))

            Column(
                modifier = Modifier.weight(1f),
                verticalArrangement = Arrangement.spacedBy(spaceXs)
            ) {
                Text(
                    text = displayUser.fullName,
                    style = FreakTheme.textStyles.labelSemibold,
                    color = textPrimary,
                )
                Text(
                    text = feedback.createdAt.toRelativeTimeString(),
                    style = FreakTheme.textStyles.bodyMedium,
                    color = textSecondary,
                )
            }

            CategoryTag(type = feedback.type)
        }

        Spacer(modifier = Modifier.height(spaceMd))

        // Message preview
        Column(modifier = Modifier.fillMaxWidth()) {
            Box(modifier = Modifier.fillMaxWidth()) {
                Text(
                    text = feedback.message,
                    style = FreakTheme.textStyles.bodyLarge,
                    color = textSecondary,
                    maxLines = if (isExpanded) expandedMaxLines else 2,
                    overflow = if (isExpanded) TextOverflow.Ellipsis else TextOverflow.Clip,
                    onTextLayout = { result ->
                        // Only update overflow when in collapsed state to avoid it being
                        // reset to false once the text is expanded.
                        if (!isExpanded) hasOverflow = result.hasVisualOverflow
                    },
                )

                if (hasOverflow && !isExpanded) {
                    Box(
                        modifier = Modifier
                            .align(Alignment.BottomCenter)
                            .fillMaxWidth()
                            .height(32.dp)
                            .background(
                                Brush.verticalGradient(
                                    colors = listOf(
                                        Color.Transparent,
                                        bgSurface
                                    )
                                )
                            )
                    )
                }
            }

            if (hasOverflow || isExpanded) {
                Spacer(modifier = Modifier.height(spaceSm))

                Text(
                    text = if (isExpanded) "Show less" else "Read more",
                    style = FreakTheme.textStyles.labelSemibold,
                    color = accentDefault,
                    modifier = Modifier
                        .align(Alignment.End)
                        .clickable { isExpanded = !isExpanded },
                )
            }
        }
    }
}

@Preview(showBackground = true, backgroundColor = 0xFF1A1B17)
@Composable
fun HomeScreenPreview() {
    FreakTheme {
        HomeScreen()
    }
}