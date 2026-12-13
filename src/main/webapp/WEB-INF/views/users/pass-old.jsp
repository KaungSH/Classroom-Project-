<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<link rel="icon" type="image/x-icon" href="${pageContext.request.contextPath}/favicon.ico?v=1" />

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Change Password | Аудитория</title>

    <!-- Bootstrap -->
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/resources/css/bootstrap.min.css">

    <!-- Application Theme -->
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/resources/css/light-mode.css">

    <!-- Fonts -->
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

        .password-page {
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 30px 20px;
        }

        .password-container {
            width: 100%;
            max-width: 1000px;
            min-height: 620px;
            display: grid;
            grid-template-columns: 0.9fr 1.1fr;
            background: #FFFFFF;
            border-radius: 22px;
            overflow: hidden;
            box-shadow: 0 20px 60px rgba(32, 40, 58, 0.09);
        }

        /* ---------------------------------
           BRAND PANEL
        --------------------------------- */

        .password-brand-panel {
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

        .password-brand-panel::before {
            content: "";
            position: absolute;
            width: 330px;
            height: 330px;
            border: 1px solid rgba(255, 255, 255, 0.08);
            border-radius: 50%;
            right: -130px;
            top: 100px;
        }

        .password-brand-panel::after {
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
            max-width: 350px;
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

        .brand-features {
            display: flex;
            flex-direction: column;
            gap: 15px;
            margin-top: 32px;
        }

        .brand-feature {
            display: flex;
            align-items: center;
            gap: 12px;
            color: #DCE3ED;
            font-size: 12px;
        }

        .feature-icon {
            width: 27px;
            height: 27px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 8px;
            background: rgba(166, 227, 161, 0.12);
            color: #A6E3A1;
            font-size: 13px;
        }

        .brand-footer {
            color: #9CAAC0;
            font-family: 'JetBrains Mono', monospace;
            font-size: 10px;
            letter-spacing: 0.5px;
        }

        /* ---------------------------------
           PASSWORD FORM PANEL
        --------------------------------- */

        .password-form-panel {
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 45px 60px;
        }

        .password-form-content {
            width: 100%;
            max-width: 410px;
        }

        .form-heading {
            margin-bottom: 27px;
        }

        .form-eyebrow {
            margin-bottom: 10px;
            color: #64748B;
            font-family: 'JetBrains Mono', monospace;
            font-size: 10px;
            font-weight: 600;
            letter-spacing: 1.5px;
            text-transform: uppercase;
        }

        .form-heading h2 {
            margin: 0 0 9px;
            color: #20283A;
            font-size: 29px;
            font-weight: 700;
            letter-spacing: -1px;
        }

        .form-heading p {
            margin: 0;
            color: #7B8798;
            font-size: 13px;
            line-height: 1.7;
        }

        .password-field {
            margin-bottom: 18px;
        }

        .password-field label {
            display: block;
            margin-bottom: 8px;
            color: #364667;
            font-size: 12px;
            font-weight: 600;
        }

        .password-input {
            width: 100%;
            height: 46px;
            padding: 0 14px;
            border: 1px solid #DCE2EA;
            border-radius: 9px;
            outline: none;
            background: #F9FAFC;
            color: #20283A;
            font-family: 'Inter', sans-serif;
            font-size: 13px;
            transition: border-color 0.2s, box-shadow 0.2s, background 0.2s;
        }

        .password-input:focus {
            border-color: #7189B2;
            background: #FFFFFF;
            box-shadow: 0 0 0 3px rgba(113, 137, 178, 0.12);
        }

        .password-input::placeholder {
            color: #A3ADBA;
        }

        .password-hint {
            margin-top: 8px;
            color: #929EAE;
            font-size: 10px;
            line-height: 1.6;
        }

        .password-error {
            margin-bottom: 20px;
            padding: 12px 14px;
            border: 1px solid #F1C5C5;
            border-radius: 8px;
            background: #FFF5F5;
            color: #B94444;
            font-size: 12px;
            line-height: 1.6;
        }

        .password-submit {
            width: 100%;
            height: 47px;
            margin-top: 7px;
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

        .password-submit:hover {
            background: #29364F;
            box-shadow: 0 7px 18px rgba(41, 54, 79, 0.18);
            transform: translateY(-1px);
        }

        .password-submit:active {
            transform: translateY(0);
        }

        .password-note {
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
        }

        .note-icon {
            flex-shrink: 0;
            color: #7189B2;
            font-size: 14px;
        }

        .form-bottom {
            margin-top: 27px;
            text-align: center;
        }

        .back-link {
            color: #526B96;
            font-size: 11px;
            font-weight: 600;
            text-decoration: none;
        }

        .back-link:hover {
            color: #29364F;
            text-decoration: underline;
        }

        .copyright {
            margin-top: 18px;
            color: #A3ADBA;
            font-family: 'JetBrains Mono', monospace;
            font-size: 9px;
        }
        
        .forgot-password-link {
		    display: flex;
		    justify-content: flex-end;
		    margin-top: 8px;
		}
		
		.forgot-password-link a {
		    color: #60749b;
		    font-size: 0.75rem;
		    font-weight: 500;
		    text-decoration: none;
		    transition: color 0.2s ease;
		}
		
		.forgot-password-link a:hover {
		    color: #354a70;
		    text-decoration: underline;
		}

        /* ---------------------------------
           RESPONSIVE
        --------------------------------- */

        @media (max-width: 850px) {
            .password-container {
                grid-template-columns: 0.8fr 1.2fr;
            }

            .password-brand-panel {
                padding: 32px;
            }

            .password-form-panel {
                padding: 40px 35px;
            }

            .brand-content h1 {
                font-size: 32px;
            }
        }

        @media (max-width: 650px) {
            .password-page {
                padding: 18px;
            }

            .password-container {
                max-width: 480px;
                grid-template-columns: 1fr;
            }

            .password-brand-panel {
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
            .brand-features,
            .brand-footer {
                display: none;
            }

            .password-form-panel {
                padding: 38px 27px;
            }
            
        }
    </style>
</head>

<body>

<div class="password-page">

    <div class="password-container">

        <!-- BRAND PANEL -->

        <aside class="password-brand-panel">

            <div class="brand-header">
                <div class="brand-logo">А</div>
                <span class="brand-name">Аудитория</span>
            </div>

            <div class="brand-content">

                <span class="brand-label">ACCOUNT SECURITY</span>

                <h1>
                    Keep your account
                    <span>secure.</span>
                </h1>

                <p>
                    Your account is your personal space.
                    Keep it protected by choosing a strong
                    password that only you know.
                </p>

                <div class="brand-features">

                    <div class="brand-feature">
                        <span class="feature-icon">✓</span>
                        <span>Use a unique password</span>
                    </div>

                    <div class="brand-feature">
                        <span class="feature-icon">✓</span>
                        <span>Avoid sharing your credentials</span>
                    </div>

                    <div class="brand-feature">
                        <span class="feature-icon">✓</span>
                        <span>Keep your account protected</span>
                    </div>

                </div>

            </div>

            <div class="brand-footer">
                АУДИТОРИЯ // LEARNING MANAGEMENT SYSTEM
            </div>

        </aside>


        <!-- PASSWORD CHANGE FORM -->

        <main class="password-form-panel">

            <div class="password-form-content">

                <div class="form-heading">

                    <div class="form-eyebrow">
                        ACCOUNT SETTINGS
                    </div>

                    <h2>Change password</h2>

                    <p>
                        Enter your current password and choose
                        a new one for your account.
                    </p>

                </div>


                <!-- ERROR MESSAGE -->

                <c:if test="${not empty error}">
                    <div class="password-error">
                        <c:out value="${error}"/>
                    </div>
                </c:if>


                <form
                    action="${pageContext.request.contextPath}/password/old"
                    method="post">

                    <!-- CURRENT PASSWORD -->

                    <div class="password-field">

                        <label for="oldPass">
                            Current Password
                        </label>

                        <input
                            type="password"
                            id="oldPass"
                            name="oldPass"
                            class="password-input"
                            placeholder="Enter your current password"
                            autocomplete="current-password"
                            required>
						<div class="forgot-password-link">
						    <a href="${pageContext.request.contextPath}/forgot-password">
						        Forgot your password?
						    </a>
						</div>
                    </div>


                    <!-- NEW PASSWORD -->

                    <div class="password-field">

                        <label for="newPassword">
                            New Password
                        </label>

                        <input
                            type="password"
                            id="newPassword"
                            name="newPassword"
                            class="password-input"
                            placeholder="Enter your new password"
                            minlength="8"
                            maxlength="25"
                            autocomplete="new-password"
                            required>

                        <div class="password-hint">
                            8–25 characters, including uppercase,
                            lowercase, a number, and a special character.
                        </div>

                    </div>


                    <!-- CONFIRM NEW PASSWORD -->

                    <div class="password-field">

                        <label for="newPassword2">
                            Confirm New Password
                        </label>

                        <input
                            type="password"
                            id="newPassword2"
                            name="newPassword2"
                            class="password-input"
                            placeholder="Re-enter your new password"
                            minlength="8"
                            maxlength="25"
                            autocomplete="new-password"
                            required>

                    </div>


                    <!-- SUBMIT -->

                    <button type="submit" class="password-submit">
                        Update Password
                    </button>

                </form>


                <!-- SECURITY NOTE -->

                <div class="password-note">
                    <span class="note-icon">ⓘ</span>

                    <span>
                        Make sure your new password is different
                        from your previous one. Avoid using passwords
                        that you use on other websites.
                    </span>
                </div>


                <div class="form-bottom">

                    <a class="back-link"
                       href="${pageContext.request.contextPath}/home">
                        ← Back to Home
                    </a>

                    <div class="copyright">
                        © АУДИТОРИЯ · YOUR LEARNING SPACE
                    </div>

                </div>

            </div>

        </main>

    </div>

</div>

</body>
</html>