<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<link rel="icon" type="image/x-icon" href="${pageContext.request.contextPath}/favicon.ico?v=1" />

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Аудитория | Reset Password</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/resources/css/bootstrap.min.css">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/resources/css/light-mode.css">

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&family=JetBrains+Mono:wght@400;500;600;700&display=swap"
          rel="stylesheet">

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            min-height: 100vh;
            margin: 0;
            font-family: 'Inter', sans-serif;
            background: #f4f6f9;
            color: #202b3c;
        }

        .auth-container {
            min-height: 100vh;
            display: flex;
        }

        /* Left branding panel */

        .brand-panel {
            width: 45%;
            min-height: 100vh;
            padding: 55px;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            color: #ffffff;
            background: linear-gradient(145deg, #17263d, #263b55 65%, #344d64);
            position: relative;
            overflow: hidden;
        }

        .brand-panel::before,
        .brand-panel::after {
            content: "";
            position: absolute;
            border: 1px solid rgba(255, 255, 255, 0.07);
            border-radius: 50%;
            pointer-events: none;
        }

        .brand-panel::before {
            width: 450px;
            height: 450px;
            right: -180px;
            bottom: -100px;
        }

        .brand-panel::after {
            width: 300px;
            height: 300px;
            right: -100px;
            bottom: -25px;
        }

        .brand-logo {
            display: flex;
            align-items: center;
            gap: 13px;
            position: relative;
            z-index: 1;
        }

        .logo-symbol {
            width: 45px;
            height: 45px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 12px;
            background: #A6E3A1;
            color: #17263d;
            font-family: 'JetBrains Mono', monospace;
            font-size: 25px;
            font-weight: 800;
        }

        .brand-name {
            font-size: 20px;
            font-weight: 700;
            letter-spacing: -0.5px;
        }

        .brand-content {
            max-width: 440px;
            position: relative;
            z-index: 1;
        }

        .brand-eyebrow {
            color: #A6E3A1;
            font-family: 'JetBrains Mono', monospace;
            font-size: 12px;
            font-weight: 600;
            letter-spacing: 2px;
            text-transform: uppercase;
            margin-bottom: 20px;
        }

        .brand-content h1 {
            font-size: clamp(34px, 4vw, 52px);
            font-weight: 800;
            line-height: 1.15;
            letter-spacing: -2px;
            margin-bottom: 22px;
        }

        .brand-content p {
            color: #c2ccda;
            font-size: 15px;
            line-height: 1.8;
            max-width: 390px;
        }

        .brand-footer {
            position: relative;
            z-index: 1;
            color: #91a0b3;
            font-size: 12px;
        }

        /* Right form panel */

        .form-panel {
            width: 55%;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 45px 30px;
        }

        .form-wrapper {
            width: 100%;
            max-width: 420px;
        }

        .form-heading {
            margin-bottom: 30px;
        }

        .form-heading .eyebrow {
            color: #6d9b70;
            font-family: 'JetBrains Mono', monospace;
            font-size: 12px;
            font-weight: 600;
            letter-spacing: 1.5px;
            text-transform: uppercase;
            margin-bottom: 13px;
        }

        .form-heading h2 {
            color: #202b3c;
            font-size: 30px;
            font-weight: 800;
            letter-spacing: -1px;
            margin-bottom: 12px;
        }

        .form-heading p {
            color: #7b8794;
            font-size: 14px;
            line-height: 1.7;
            margin: 0;
        }

        .form-label {
            color: #344054;
            font-size: 13px;
            font-weight: 600;
            margin-bottom: 9px;
        }

        .form-control {
            min-height: 49px;
            border: 1px solid #dce2e9;
            border-radius: 9px;
            background: #ffffff;
            color: #202b3c;
            font-family: 'Inter', sans-serif;
            font-size: 14px;
            padding: 12px 15px;
            box-shadow: none;
        }

        .form-control:focus {
            border-color: #A6E3A1;
            box-shadow: 0 0 0 3px rgba(166, 227, 161, 0.2);
        }

        .password-hint {
            color: #98a2b3;
            font-size: 11px;
            line-height: 1.6;
            margin-top: 7px;
        }

        .submit-button {
            width: 100%;
            min-height: 49px;
            margin-top: 12px;
            border: none;
            border-radius: 9px;
            background: #A6E3A1;
            color: #17263d;
            font-size: 14px;
            font-weight: 700;
            transition: background 0.2s ease, transform 0.2s ease;
        }

        .submit-button:hover {
            background: #91d78c;
            transform: translateY(-1px);
        }

        .error-message {
            padding: 12px 14px;
            margin-bottom: 20px;
            border: 1px solid #f1c6c6;
            border-radius: 8px;
            background: #fff1f1;
            color: #b42318;
            font-size: 13px;
            line-height: 1.5;
        }

        .form-note {
            margin-top: 22px;
            color: #98a2b3;
            font-family: 'JetBrains Mono', monospace;
            font-size: 11px;
            text-align: center;
        }

        @media (max-width: 850px) {
            .brand-panel {
                width: 40%;
                padding: 35px;
            }

            .form-panel {
                width: 60%;
            }

            .brand-content h1 {
                font-size: 36px;
            }
        }

        @media (max-width: 650px) {
            .auth-container {
                flex-direction: column;
            }

            .brand-panel {
                width: 100%;
                min-height: auto;
                padding: 28px;
            }

            .brand-content {
                margin: 45px 0 30px;
            }

            .brand-content h1 {
                font-size: 34px;
            }

            .brand-footer {
                display: none;
            }

            .form-panel {
                width: 100%;
                min-height: auto;
                padding: 45px 25px;
            }
        }
    </style>
</head>

<body>

<div class="auth-container">

    <!-- Branding Panel -->
    <section class="brand-panel">

        <div class="brand-logo">
            <div class="logo-symbol">А</div>
            <span class="brand-name">Аудитория</span>
        </div>

        <div class="brand-content">
            <div class="brand-eyebrow">Account Security</div>

            <h1>Secure your account. Start again.</h1>

            <p>
                You're almost there.
                Verify your email code and choose a new password
                to get back into your classroom.
            </p>
        </div>

        <div class="brand-footer">
            Аудитория &copy; 2026. All rights reserved.
        </div>

    </section>


    <!-- Reset Password Form -->
    <main class="form-panel">

        <div class="form-wrapper">

            <div class="form-heading">
                <div class="eyebrow">Password Recovery</div>

                <h2>Reset your password</h2>

                <p>
                    Enter the verification code sent to your email,
                    then create a new password for your account.
                </p>
            </div>

            <c:if test="${not empty error}">
                <div class="error-message" role="alert">
                    <c:out value="${error}"/>
                </div>
            </c:if>

            <form action="${pageContext.request.contextPath}/reset-password"
                  method="post">

                <!-- Verification Code -->
                <div class="mb-3">
                    <label for="otp" class="form-label">
                        Verification Code
                    </label>

                    <input type="text"
                           class="form-control"
                           id="otp"
                           name="otp"
                           placeholder="Enter your 6-digit code"
                           maxlength="6"
                           pattern="[0-9]{6}"
                           inputmode="numeric"
                           autocomplete="one-time-code"
                           required>
                </div>

                <!-- New Password -->
                <div class="mb-3">
                    <label for="password" class="form-label">
                        New Password
                    </label>

                    <input type="password"
                           class="form-control"
                           id="password"
                           name="password"
                           placeholder="Create a new password"
                           minlength="8"
                           maxlength="25"
                           autocomplete="new-password"
                           required>

                    <div class="password-hint">
                        8–25 characters, including uppercase, lowercase,
                        a number, and a special character.
                    </div>
                </div>

                <!-- Confirm Password -->
                <div class="mb-3">
                    <label for="confirmPassword" class="form-label">
                        Confirm New Password
                    </label>

                    <input type="password"
                           class="form-control"
                           id="confirmPassword"
                           name="confirmPassword"
                           placeholder="Re-enter your new password"
                           minlength="8"
                           maxlength="25"
                           autocomplete="new-password"
                           required>
                </div>

                <button type="submit" class="submit-button">
                    Reset Password
                </button>

            </form>

            <div class="form-note">
                SECURE ACCOUNT RECOVERY
            </div>

        </div>

    </main>

</div>

</body>
</html>