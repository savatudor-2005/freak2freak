package com.freak2freak.ui.screens

import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.gestures.detectTapGestures
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.imePadding
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.text.KeyboardOptions
import androidx.compose.foundation.text.input.TextFieldLineLimits
import androidx.compose.foundation.text.input.TextObfuscationMode
import androidx.compose.foundation.text.input.rememberTextFieldState
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.automirrored.filled.ArrowForward
import androidx.compose.material.icons.filled.Visibility
import androidx.compose.material.icons.filled.VisibilityOff
import androidx.compose.material.icons.outlined.WarningAmber
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.SecureTextField
import androidx.compose.material3.Text
import androidx.compose.material3.TextField
import androidx.compose.material3.TextFieldDefaults
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.input.pointer.pointerInput
import androidx.compose.ui.platform.LocalFocusManager
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.text.input.ImeAction
import androidx.compose.ui.text.input.KeyboardType
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.unit.dp
import androidx.lifecycle.viewmodel.compose.viewModel
import com.freak2freak.R
import com.freak2freak.ui.components.FreakButton
import com.freak2freak.ui.components.FreakHeader
import com.freak2freak.ui.theme.FreakTheme
import com.freak2freak.ui.theme.accentDefault
import com.freak2freak.ui.theme.bgBase
import com.freak2freak.ui.theme.bgSurface
import com.freak2freak.ui.theme.cardShape
import com.freak2freak.ui.theme.destructive
import com.freak2freak.ui.theme.spaceLg
import com.freak2freak.ui.theme.spaceMd
import com.freak2freak.ui.theme.spaceSm
import com.freak2freak.ui.theme.spaceXl
import com.freak2freak.ui.theme.spaceXxl
import com.freak2freak.ui.theme.textPrimary


@Composable
fun LoginScreen(onLoginClick: () -> Unit) {
    val viewModel: LoginViewModel = viewModel()
    val uiState = viewModel.uiState

    val emailState = rememberTextFieldState()
    val passwordState = rememberTextFieldState()
    var passwordHidden by rememberSaveable { mutableStateOf(true) }
    var isError by rememberSaveable { mutableStateOf(false) }
    val scrollState = rememberScrollState()
    val focusManager = LocalFocusManager.current

    LaunchedEffect(uiState.isLoggedIn) {
        if (uiState.isLoggedIn) onLoginClick()
    }

    LaunchedEffect(uiState.error) {
        if (uiState.error != null) isError = true
    }

    LaunchedEffect(emailState.text, passwordState.text) {
        isError = false
    }

    Column(
        modifier = Modifier
            .fillMaxSize()
            .background(bgBase)
            .imePadding()
            .verticalScroll(scrollState)
            .pointerInput(Unit) {
                detectTapGestures(onTap = {
                    focusManager.clearFocus()
                })
            },

        verticalArrangement = Arrangement.SpaceBetween,
        horizontalAlignment = Alignment.Start
    ) {
        FreakHeader(
            titleText = "freak\n2freak",
            horizontalAlignment = Alignment.Start,
            textAlign = TextAlign.Start,
            modifier = Modifier
                .padding(top = 80.dp, start = spaceXl)
        )

        Column(
            modifier = Modifier.fillMaxWidth(),
            horizontalAlignment = Alignment.CenterHorizontally,
            verticalArrangement = Arrangement.Center
        ) {
            TextField(
                modifier = Modifier
                    .fillMaxWidth()
                    .padding(horizontal = spaceXl)
                    .height(56.dp)
                    .then(if (isError) Modifier.border(1.dp, destructive, cardShape) else Modifier),
                shape = cardShape,
                state = emailState,
                label = { Text("Enter your email") },
                lineLimits = TextFieldLineLimits.SingleLine,
                keyboardOptions = KeyboardOptions(
                    keyboardType = KeyboardType.Email,
                    imeAction = ImeAction.Next
                ),
                colors = TextFieldDefaults.colors(
                    focusedContainerColor = bgSurface,
                    unfocusedContainerColor = bgSurface,
                    focusedIndicatorColor = Color.Transparent,
                    unfocusedIndicatorColor = Color.Transparent,
                    focusedTextColor = textPrimary,
                    unfocusedTextColor = textPrimary,
                    cursorColor = accentDefault
                ),
            )

            Spacer(modifier = Modifier.height(spaceLg))

            SecureTextField(
                modifier = Modifier
                    .fillMaxWidth()
                    .padding(horizontal = spaceXl)
                    .height(56.dp)
                    .then(if (isError) Modifier.border(1.dp, destructive, cardShape) else Modifier),
                shape = cardShape,
                colors = TextFieldDefaults.colors(
                    focusedContainerColor = bgSurface,
                    unfocusedContainerColor = bgSurface,
                    focusedIndicatorColor = Color.Transparent,
                    unfocusedIndicatorColor = Color.Transparent,
                    focusedTextColor = textPrimary,
                    unfocusedTextColor = textPrimary,
                    cursorColor = accentDefault
                ),
                state = passwordState,
                label = { Text("Enter your password") },
                keyboardOptions = KeyboardOptions(
                    autoCorrectEnabled = false,
                    keyboardType = if (passwordHidden) KeyboardType.Password else KeyboardType.Text,
                    imeAction = ImeAction.Done
                ),
                onKeyboardAction = {
                    //focusManager.clearFocus()
                    if (emailState.text.isEmpty() || passwordState.text.isEmpty()) {
                        isError = true
                    } else {
                        isError = false
                        viewModel.login(
                            email = emailState.text.toString(),
                            password = passwordState.text.toString(),
                        )
                    }
                },
                textObfuscationMode = if (passwordHidden) TextObfuscationMode.RevealLastTyped
                else TextObfuscationMode.Visible,
                trailingIcon = {
                    IconButton(onClick = {
                        passwordHidden = !passwordHidden
                        focusManager.clearFocus()

                    }) {
                        val visibilityIcon =
                            if (passwordHidden) Icons.Filled.Visibility else Icons.Filled.VisibilityOff
                        Icon(imageVector = visibilityIcon, contentDescription = null)
                    }
                },
            )

            if (isError) {
                Spacer(modifier = Modifier.height(spaceMd))
                Row(
                    modifier = Modifier
                        .fillMaxWidth()
                        .padding(horizontal = spaceXl),
                    verticalAlignment = Alignment.CenterVertically
                ) {
                    Icon(
                        imageVector = Icons.Outlined.WarningAmber,
                        contentDescription = "Error",
                        tint = destructive,
                        modifier = Modifier.size(18.dp)
                    )
                    Spacer(modifier = Modifier.width(spaceSm))
                    Text(
                        text = uiState.error ?: stringResource(id = R.string.login_error),
                        color = destructive,
                        style = FreakTheme.textStyles.bodyMedium
                    )
                }
                Spacer(modifier = Modifier.height(spaceMd))
            } else {
                Spacer(modifier = Modifier.height(spaceLg))
            }

            FreakButton(
                text = if (uiState.isLoading) "Logging in..." else "Log in",
                onClick = {
                    if (emailState.text.isEmpty() || passwordState.text.isEmpty()) {
                        isError = true
                    } else {
                        isError = false
                        viewModel.login(
                            email = emailState.text.toString(),
                            password = passwordState.text.toString(),
                        )
                    }
                },
                enabled = !uiState.isLoading,
                modifier = Modifier
                    .fillMaxWidth()
                    .padding(horizontal = spaceXl),
                icon = Icons.AutoMirrored.Filled.ArrowForward,
            )

            Spacer(modifier = Modifier.height(spaceXxl))
        }
    }
}
