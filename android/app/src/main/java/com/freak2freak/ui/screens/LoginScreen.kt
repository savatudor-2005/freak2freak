package com.freak2freak.ui.screens

import androidx.compose.foundation.background
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.text.KeyboardOptions
import androidx.compose.foundation.text.input.TextObfuscationMode
import androidx.compose.foundation.text.input.rememberTextFieldState
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.automirrored.filled.ArrowForward
import androidx.compose.material.icons.filled.Visibility
import androidx.compose.material.icons.filled.VisibilityOff
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.SecureTextField
import androidx.compose.material3.Text
import androidx.compose.material3.TextField
import androidx.compose.material3.TextFieldDefaults
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.text.input.KeyboardType
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.unit.dp
import com.freak2freak.ui.components.FreakButton
import com.freak2freak.ui.components.FreakHeader
import com.freak2freak.ui.theme.accentDefault
import com.freak2freak.ui.theme.bgBase
import com.freak2freak.ui.theme.bgSurface
import com.freak2freak.ui.theme.cardShape
import com.freak2freak.ui.theme.spaceLg
import com.freak2freak.ui.theme.spaceXl
import com.freak2freak.ui.theme.spaceXxl
import com.freak2freak.ui.theme.textPrimary


@Composable
fun LoginScreen(onLoginClick: () -> Unit)
{
    Box(
        modifier = Modifier.fillMaxSize().background(bgBase),
        contentAlignment = Alignment.BottomCenter,
    )
    {
        FreakHeader(
            titleText = "freak\n2freak",
            horizontalAlignment = Alignment.Start,
            textAlign = TextAlign.Start,
            modifier = Modifier
                .align(Alignment.TopStart)
                .padding(top = 80.dp, start = spaceXl)
        )

        Column(
            horizontalAlignment = Alignment.CenterHorizontally,
            verticalArrangement = Arrangement.Center
        ) {
            TextField(
                modifier = Modifier.fillMaxWidth().padding(horizontal = spaceXl).height(56.dp),
                shape = cardShape,
                state = rememberTextFieldState(),
                label = {Text("Enter your email")},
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

            var passwordHidden by rememberSaveable { mutableStateOf(true)}

            SecureTextField(
                modifier = Modifier.fillMaxWidth().padding(horizontal = spaceXl).height(56.dp),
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
                state = rememberTextFieldState(),
                label = {Text("Enter your password")},
                keyboardOptions =
                    KeyboardOptions(
                        autoCorrectEnabled = false,
                        keyboardType =
                            if (passwordHidden) KeyboardType.Password else KeyboardType.Text,
                    ),
                textObfuscationMode =
                    if(passwordHidden) TextObfuscationMode.RevealLastTyped
                else TextObfuscationMode.Visible,
                trailingIcon = {
                    IconButton(onClick = {passwordHidden = !passwordHidden}) {
                        val visibilityIcon =
                            if(passwordHidden) Icons.Filled.Visibility else Icons.Filled.VisibilityOff

                        val description = if (passwordHidden) "Show password" else "Hide password"
                        Icon(imageVector = visibilityIcon, contentDescription = description)
                    }
                },
            )

            Spacer(modifier = Modifier.height(spaceLg))

            FreakButton(
                text = "Log in",
                onClick = onLoginClick,
                modifier = Modifier
                    .fillMaxWidth()
                    .padding(horizontal = spaceXl),
                icon = Icons.AutoMirrored.Filled.ArrowForward
            )
            Spacer(modifier = Modifier.height(spaceXxl))
        }
    }
}
