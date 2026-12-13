<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<link rel="icon" type="image/x-icon" href="${pageContext.request.contextPath}/favicon.ico?v=1" />

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Verify Email | Аудитория</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/resources/css/bootstrap.min.css">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/resources/css/light-mode.css">

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com">

    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&family=JetBrains+Mono:wght@400;500;600;700&display=swap"
          rel="stylesheet">

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            min-height: 100vh;
            font-family: 'Inter', sans-serif;
            background: #F3F5F8;
            color: #20283A;
        }

        .verification-page {
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 30px 20px;
        }

        .verification-container {
            width: 100%;
            max-width: 950px;
            min-height: 570px;
            display: grid;
            grid-template-columns: 0.9fr 1.1fr;
            background: #FFFFFF;
            border-radius: 22px;
            overflow: hidden;
            box-shadow: 0 20px 60px rgba(32, 40, 58, 0.09);
        }

        /* BRAND PANEL */

        .verification-brand-panel {
            position: relative;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            padding: 42px;
            color: #FFFFFF;
            background: linear-gradient(
                145deg,
                #20283A 0%,
                #29364F 55%,
                #364667 100%
            );
            overflow: hidden;
        }

        .verification-brand-panel::before {
            content: "";
            position: absolute;
            width: 330px;
            height: 330px;
            border: 1px solid rgba(255, 255, 255, 0.08);
            border-radius: 50%;
            right: -130px;
            top: 100px;
        }

        .verification-brand-panel::after {
            content: "";
            position: absolute;
            width: 230px;
            height: 230px;
            border: 1px solid rgba(255, 255, 255, 0.06);
            border-radius: 50%;
            right: -80px;
            top: 150px;
        }

        .brand-header,
        .brand-content,
        .brand-footer {
            position: relative;
            z-index: 1;
        }

        .brand-header {
            display: flex;
            align-items: center;
            gap: 13px;
        }

        .brand-logo {
            width: 46px;
            height: 46px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 13px;
            background: #A6E3A1;
            color: #20283A;
            font-family: 'JetBrains Mono', monospace;
            font-size: 25px;
            font-weight: 800;
        }

        .brand-name {
            font-size: 21px;
            font-weight: 700;
            letter-spacing: -0.7px;
        }

        .brand-content {
            margin: auto 0;
            padding: 65px 0;
        }

        .brand-label {
            display: inline-block;
            margin-bottom: 22px;
            padding: 7px 12px;
            border: 1px solid rgba(166, 227, 161, 0.3);
            border-radius: 6px;
            color: #A6E3A1;
            font-family: 'JetBrains Mono', monospace;
            font-size: 10px;
            font-weight: 600;
            letter-spacing: 1.5px;
            text-transform: uppercase;
        }

        .brand-content h1 {
            max-width: 340px;
            margin: 0 0 20px;
            font-size: 39px;
            line-height: 1.2;
            font-weight: 700;
            letter-spacing: -1.7px;
        }

        .brand-content h1 span {
            color: #A6E3A1;
        }

        .brand-content p {
            max-width: 330px;
            margin: 0;
            color: #C1CAD8;
            font-size: 13px;
            line-height: 1.9;
        }

        .brand-footer {
            color: #9CAAC0;
            font-family: 'JetBrains Mono', monospace;
            font-size: 10px;
            letter-spacing: 0.5px;
        }

        /* VERIFICATION PANEL */

        .verification-form-panel {
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 55px 60px;
        }

        .verification-content {
            width: 100%;
            max-width: 390px;
            text-align: center;
        }

        .verification-icon {
            width: 76px;
            height: 76px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 27px;
            border-radius: 22px;
            background: #EEF5ED;
            color: #527B50;
            font-size: 31px;
        }

        .form-eyebrow {
            margin-bottom: 11px;
            color: #64748B;
            font-family: 'JetBrains Mono', monospace;
            font-size: 10px;
            font-weight: 600;
            letter-spacing: 1.5px;
            text-transform: uppercase;
        }

        .verification-content h2 {
            margin: 0 0 13px;
            color: #20283A;
            font-size: 28px;
            font-weight: 700;
            letter-spacing: -1px;
        }

        .verification-description {
            margin: 0 auto 30px;
            max-width: 330px;
            color: #7B8798;
            font-size: 13px;
            line-height: 1.8;
        }

        .verification-error {
            margin-bottom: 22px;
            padding: 12px 14px;
            border: 1px solid #F1C5C5;
            border-radius: 8px;
            background: #FFF5F5;
            color: #B94444;
            font-size: 12px;
            line-height: 1.6;
            text-align: left;
        }

        .otp-label {
            display: block;
            margin-bottom: 12px;
            color: #364667;
            font-size: 12px;
            font-weight: 600;
            text-align: left;
        }

        .otp-input {
            width: 100%;
            height: 62px;
            padding: 0 15px;
            border: 1px solid #DCE2EA;
            border-radius: 10px;
            outline: none;
            background: #F9FAFC;
            color: #20283A;
            font-family: 'JetBrains Mono', monospace;
            font-size: 25px;
            font-weight: 700;
            letter-spacing: 12px;
            text-align: center;
            transition: border-color 0.2s, box-shadow 0.2s, background 0.2s;
        }

        .otp-input::placeholder {
            color: #C5CDD7;
            letter-spacing: 12px;
        }

        .otp-input:focus {
            border-color: #7189B2;
            background: #FFFFFF;
            box-shadow: 0 0 0 3px rgba(113, 137, 178, 0.12);
        }

        .otp-hint {
            margin-top: 10px;
            color: #929EAE;
            font-size: 10px;
            text-align: left;
        }

        .verify-submit {
            width: 100%;
            height: 48px;
            margin-top: 25px;
            border: none;
            border-radius: 9px;
            background: #364667;
            color: #FFFFFF;
            font-family: 'Inter', sans-serif;
            font-size: 13px;
            font-weight: 600;
            cursor: pointer;
            transition: background 0.2s, transform 0.2s, box-shadow 0.2s;
        }

        .verify-submit:hover {
            background: #29364F;
            box-shadow: 0 7px 18px rgba(41, 54, 79, 0.18);
            transform: translateY(-1px);
        }

        .verify-submit:active {
            transform: translateY(0);
        }

        /* RESEND CODE */

        .resend-section {
            margin-top: 20px;
            text-align: center;
        }

        .resend-text {
            margin-bottom: 7px;
            color: #929EAE;
            font-size: 11px;
        }

        .resend-button {
            padding: 5px 8px;
            border: none;
            background: transparent;
            color: #526B96;
            font-family: 'Inter', sans-serif;
            font-size: 12px;
            font-weight: 700;
            cursor: pointer;
            transition: color 0.2s;
        }

        .resend-button:hover {
            color: #29364F;
            text-decoration: underline;
        }

        .verification-note {
            display: flex;
            align-items: flex-start;
            gap: 10px;
            margin-top: 22px;
            padding: 13px;
            border-radius: 9px;
            background: #F3F6FA;
            color: #7B8798;
            font-size: 10px;
            line-height: 1.7;
            text-align: left;
        }

        .note-icon {
            flex-shrink: 0;
            color: #7189B2;
            font-size: 14px;
        }

        .verification-bottom {
            margin-top: 30px;
            color: #A3ADBA;
            font-family: 'JetBrains Mono', monospace;
            font-size: 9px;
        }

        /* RESPONSIVE */

        @media (max-width: 800px) {
            .verification-container {
                grid-template-columns: 0.8fr 1.2fr;
            }

            .verification-brand-panel {
                padding: 32px;
            }

            .verification-form-panel {
                padding: 40px 30px;
            }

            .brand-content h1 {
                font-size: 32px;
            }
        }

        @media (max-width: 650px) {
            .verification-page {
                padding: 18px;
            }

            .verification-container {
                max-width: 480px;
                grid-template-columns: 1fr;
            }

            .verification-brand-panel {
                min-height: 190px;
                padding: 25px;
            }

            .brand-content {
                padding: 25px 0 5px;
            }

            .brand-content h1 {
                font-size: 27px;
            }

            .brand-content p,
            .brand-footer {
                display: none;
            }

            .verification-form-panel {
                padding: 40px 27px;
            }
        }
    </style>
</head>

<body>

<div class="verification-page">

    <div class="verification-container">

        <!-- BRAND PANEL -->

        <aside class="verification-brand-panel">

            <div class="brand-header">
                <div class="brand-logo">А</div>
                <span class="brand-name">Аудитория</span>
            </div>

            <div class="brand-content">

                <span class="brand-label">ACCOUNT SECURITY</span>

                <h1>
                    One more step to
                    <span>get started.</span>
                </h1>

                <p>
                    We want to make sure your account belongs to you.
                    A quick email verification will get you one step
                    closer to your learning space.
                </p>

            </div>

            <div class="brand-footer">
                АУДИТОРИЯ // LEARNING MANAGEMENT SYSTEM
            </div>

        </aside>


        <!-- VERIFICATION FORM -->

        <main class="verification-form-panel">

            <div class="verification-content">

                <div class="verification-icon">
                    ✉
                </div>

                <div class="form-eyebrow">
                    EMAIL VERIFICATION
                </div>

                <h2>Verify your email</h2>

                <p class="verification-description">
                    Enter the six-digit verification code sent to
                    your email address to activate your account.
                </p>


                <!-- ERROR MESSAGE -->

                <c:if test="${not empty error}">
                    <div class="verification-error">
                        ${error}
                    </div>
                </c:if>


                <!-- OTP VERIFICATION -->

                <form
                    action="${pageContext.request.contextPath}/verify-email"
                    method="post">

                    <label class="otp-label" for="otp">
                        Verification Code
                    </label>

                    <input
                        type="text"
                        id="otp"
                        name="otp"
                        class="otp-input"
                        placeholder="••••••"
                        maxlength="6"
                        pattern="[0-9]{6}"
                        inputmode="numeric"
                        autocomplete="one-time-code"
                        required
                        autofocus>

                    <div class="otp-hint">
                        Enter all six digits from your verification email.
                    </div>

                    <button type="submit" class="verify-submit">
                        Verify Email
                    </button>

                </form>


                <!-- RESEND OTP -->

                <div class="resend-section">

                    <div class="resend-text">
                        Didn't receive the code?
                    </div>

                    <form
                        action="${pageContext.request.contextPath}/resend-otp"
                        method="post">

                        <button type="submit" class="resend-button">
                            Resend Verification Code
                        </button>

                    </form>

                </div>


                <!-- INFORMATION -->

                <div class="verification-note">
                    <span class="note-icon">ⓘ</span>

                    <span>
                        If you cannot find the verification email,
                        check your spam or junk folder. Verification
                        codes may expire, so use the most recent code.
                    </span>
                </div>


                <div class="verification-bottom">
                    © АУДИТОРИЯ · YOUR LEARNING SPACE
                </div>

            </div>

        </main>

    </div>

</div>

</body>
</html>