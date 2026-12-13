<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<link rel="icon" type="image/x-icon" href="${pageContext.request.contextPath}/favicon.ico?v=1" />

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Sign In | Classroom</title>

    <!-- Bootstrap -->
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/resources/css/bootstrap.min.css">

    <!-- Classroom Theme -->
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/resources/css/light-mode.css">

    <!-- Modern Typography -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&family=JetBrains+Mono:wght@400;500;600;700&display=swap"
          rel="stylesheet">

    <style>
    	.login-options {
		    display: flex;
		    align-items: center;
		    justify-content: space-between;
		    gap: 12px;
		    margin-top: 14px;
		    margin-bottom: 5px;
		}
		
		.remember-me {
		    display: inline-flex;
		    align-items: center;
		    gap: 8px;
		    color: #7b8794;
		    font-size: 13px;
		    font-weight: 500;
		    cursor: pointer;
		    user-select: none;
		    margin: 0;
		}
		
		.remember-me input {
		    width: 15px;
		    height: 15px;
		    margin: 0;
		    accent-color: #A6E3A1;
		    cursor: pointer;
		}
		
		.forgot-password-link {
		    color: #7b8794;
		    font-size: 13px;
		    font-weight: 500;
		    text-decoration: none;
		    transition: color 0.2s ease;
		}
		
		.forgot-password-link:hover {
		    color: #6d9b70;
		    text-decoration: underline;
		}

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: 'Inter', sans-serif;
            background: #f3f5f9;
            color: #20283a;
            -webkit-font-smoothing: antialiased;
        }

        a {
            text-decoration: none;
        }

        .login-page {
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 40px 20px;
            background:
                radial-gradient(circle at 10% 10%,
                    rgba(166, 227, 161, 0.18), transparent 30%),
                radial-gradient(circle at 90% 90%,
                    rgba(89, 116, 166, 0.12), transparent 30%),
                #f3f5f9;
        }

        .login-container {
            width: 100%;
            max-width: 1050px;
            min-height: 650px;
            display: grid;
            grid-template-columns: 1fr 1fr;
            background: #ffffff;
            border-radius: 24px;
            overflow: hidden;
            border: 1px solid #e7eaf0;
            box-shadow: 0 25px 70px rgba(32, 40, 58, 0.10);
        }

        /* LEFT PANEL */

        .login-brand-panel {
            position: relative;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            padding: 48px;
            overflow: hidden;
            background: linear-gradient(145deg, #20283a, #303e59 65%, #405477);
            color: #ffffff;
        }

        .login-brand-panel::before {
            content: "";
            position: absolute;
            width: 350px;
            height: 350px;
            right: -140px;
            top: -130px;
            border-radius: 50%;
            background: rgba(166, 227, 161, 0.09);
        }

        .login-brand-panel::after {
            content: "";
            position: absolute;
            width: 280px;
            height: 280px;
            bottom: -120px;
            left: -100px;
            border-radius: 50%;
            border: 1px solid rgba(255,255,255,0.10);
        }

        .brand-logo {
            position: relative;
            z-index: 1;
            display: flex;
            align-items: center;
            gap: 12px;
            color: #ffffff;
            font-size: 21px;
            font-weight: 800;
            letter-spacing: -0.7px;
        }

        .brand-icon {
            width: 42px;
            height: 42px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 13px;
            background: #a6e3a1;
            color: #20283a;
            font-family: 'JetBrains Mono', monospace;
            font-size: 20px;
            font-weight: 800;
        }

        .brand-content {
            position: relative;
            z-index: 1;
            max-width: 390px;
        }

        .brand-label {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            margin-bottom: 24px;
            padding: 8px 13px;
            border: 1px solid rgba(255,255,255,0.15);
            border-radius: 30px;
            background: rgba(255,255,255,0.07);
            color: #c8d3e5;
            font-family: 'JetBrains Mono', monospace;
            font-size: 11px;
            letter-spacing: 0.5px;
        }

        .brand-label::before {
            content: "";
            width: 7px;
            height: 7px;
            border-radius: 50%;
            background: #a6e3a1;
        }

        .brand-content h1 {
            margin: 0 0 20px;
            color: #ffffff;
            font-size: clamp(32px, 4vw, 46px);
            font-weight: 800;
            line-height: 1.15;
            letter-spacing: -2px;
        }

        .brand-content h1 span {
            color: #a6e3a1;
        }

        .brand-content p {
            margin: 0;
            color: #c4cede;
            font-size: 15px;
            line-height: 1.9;
        }

        .brand-features {
            display: flex;
            flex-direction: column;
            gap: 15px;
            margin-top: 35px;
        }

        .brand-feature {
            display: flex;
            align-items: center;
            gap: 12px;
            color: #e1e7f0;
            font-size: 13px;
        }

        .feature-check {
            width: 23px;
            height: 23px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 7px;
            background: rgba(166, 227, 161, 0.15);
            color: #a6e3a1;
            font-size: 12px;
        }

        .brand-bottom {
            position: relative;
            z-index: 1;
            color: #aab7ca;
            font-family: 'JetBrains Mono', monospace;
            font-size: 10px;
            letter-spacing: 0.4px;
        }

        /* RIGHT PANEL */

        .login-form-panel {
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 55px 50px;
        }

        .login-form-content {
            width: 100%;
            max-width: 365px;
        }

        .mobile-brand {
            display: none;
        }

        .form-heading {
            margin-bottom: 35px;
        }

        .form-eyebrow {
            margin-bottom: 12px;
            color: #60749b;
            font-family: 'JetBrains Mono', monospace;
            font-size: 11px;
            font-weight: 600;
            letter-spacing: 1px;
            text-transform: uppercase;
        }

        .form-heading h2 {
            margin: 0 0 10px;
            color: #20283a;
            font-size: 32px;
            font-weight: 800;
            letter-spacing: -1.3px;
        }

        .form-heading p {
            margin: 0;
            color: #8590a2;
            font-size: 14px;
            line-height: 1.7;
        }

        .login-field {
            margin-bottom: 22px;
        }

        .login-field label {
            display: block;
            margin-bottom: 9px;
            color: #303b50;
            font-size: 13px;
            font-weight: 700;
        }

        .login-input {
            width: 100%;
            height: 51px;
            padding: 0 15px;
            border: 1px solid #dfe4ec;
            border-radius: 11px;
            outline: none;
            background: #fafbfd;
            color: #20283a;
            font-family: 'Inter', sans-serif;
            font-size: 13px;
            transition: all 0.2s ease;
        }

        .login-input::placeholder {
            color: #a5adba;
        }

        .login-input:focus {
            border-color: #60749b;
            background: #ffffff;
            box-shadow: 0 0 0 4px rgba(96, 116, 155, 0.10);
        }

        .field-error {
            display: block;
            margin-top: 7px;
            color: #d9534f;
            font-size: 11px;
        }

        .login-error {
            padding: 13px 15px;
            margin-bottom: 22px;
            border: 1px solid #f1c9c9;
            border-radius: 10px;
            background: #fff3f3;
            color: #b83e3e;
            font-size: 12px;
            line-height: 1.6;
        }

        .forgot-row {
            display: flex;
            justify-content: flex-end;
            margin-top: -10px;
            margin-bottom: 24px;
        }

        .forgot-link {
            color: #60749b;
            font-size: 12px;
            font-weight: 700;
            transition: color 0.2s ease;
        }

        .forgot-link:hover {
            color: #354a70;
            text-decoration: underline;
        }

        .login-submit {
            width: 100%;
            height: 52px;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            border: none;
            border-radius: 11px;
            background: #27364f;
            color: #ffffff;
            font-family: 'Inter', sans-serif;
            font-size: 14px;
            font-weight: 700;
            cursor: pointer;
            transition: all 0.2s ease;
        }

        .login-submit:hover {
            background: #3c5277;
            transform: translateY(-1px);
            box-shadow: 0 8px 20px rgba(39, 54, 79, 0.18);
        }

        .login-submit:active {
            transform: translateY(0);
        }

        .login-divider {
            display: flex;
            align-items: center;
            gap: 14px;
            margin: 30px 0;
            color: #a0a9b7;
            font-size: 11px;
        }

        .login-divider::before,
        .login-divider::after {
            content: "";
            flex: 1;
            height: 1px;
            background: #e9edf2;
        }

        .signup-text {
            margin: 0;
            color: #8993a2;
            font-size: 12px;
            text-align: center;
        }

        .signup-link {
            color: #354b70;
            font-weight: 800;
            transition: color 0.2s ease;
        }

        .signup-link:hover {
            color: #6d9b68;
        }

        .form-bottom {
            margin-top: 45px;
            color: #b0b8c4;
            font-family: 'JetBrains Mono', monospace;
            font-size: 10px;
            text-align: center;
        }

        /* RESPONSIVE */

        @media (max-width: 800px) {
            .login-container {
                max-width: 500px;
                grid-template-columns: 1fr;
            }

            .login-brand-panel {
                min-height: 220px;
                padding: 30px;
            }

            .brand-content {
                margin-top: 35px;
            }

            .brand-content h1 {
                font-size: 30px;
            }

            .brand-content p {
                font-size: 13px;
            }

            .brand-features,
            .brand-bottom {
                display: none;
            }

            .login-form-panel {
                padding: 40px 35px;
            }
        }

        @media (max-width: 480px) {
            .login-page {
                padding: 15px;
            }

            .login-container {
                border-radius: 17px;
            }

            .login-brand-panel {
                min-height: 190px;
                padding: 24px;
            }

            .brand-content {
                margin-top: 25px;
            }

            .brand-content h1 {
                font-size: 26px;
            }

            .brand-content p {
                font-size: 12px;
            }

            .login-form-panel {
                padding: 35px 24px;
            }

            .form-heading h2 {
                font-size: 28px;
            }
        }
    </style>
</head>

<body>

<main class="login-page">

    <section class="login-container">

        <!-- BRANDING PANEL -->
        <aside class="login-brand-panel">

            <a class="brand-logo"
               href="${pageContext.request.contextPath}/">

                <span class="brand-icon">А</span>
                <span>Аудитория</span>

            </a>

            <div class="brand-content">

                <span class="brand-label">
                    LEARNING MANAGEMENT SYSTEM
                </span>

                <h1>
                    Your learning journey,
                    <span>all in one place.</span>
                </h1>

                <p>
                    Stay connected with your classrooms,
                    keep track of assignments, and make
                    learning a little more organized.
                </p>

                <div class="brand-features">

                    <div class="brand-feature">
                        <span class="feature-check">✓</span>
                        Manage your classrooms
                    </div>

                    <div class="brand-feature">
                        <span class="feature-check">✓</span>
                        Keep up with assignments
                    </div>

                    <div class="brand-feature">
                        <span class="feature-check">✓</span>
                        Stay connected with your teachers
                    </div>

                </div>

            </div>

            <div class="brand-bottom">
                CLASSROOM PLATFORM · TEACH · LEARN · GROW
            </div>

        </aside>


        <!-- LOGIN FORM PANEL -->
        <section class="login-form-panel">

            <div class="login-form-content">

                <header class="form-heading">

                    <div class="form-eyebrow">
                        WELCOME BACK
                    </div>

                    <h2>Sign in</h2>

                    <p>
                        Enter your credentials to access your account.
                    </p>

                </header>


                <!-- GENERAL LOGIN ERROR -->
                <c:if test="${not empty error}">

                    <div class="login-error" role="alert">
                        <c:out value="${error}"/>
                    </div>

                </c:if>


                <!-- SPRING LOGIN FORM -->
                <form:form modelAttribute="login"
                           method="post"
                           action="${pageContext.request.contextPath}/login">

                    <!-- EMAIL -->
                    <div class="login-field">

                        <label for="email">
                            Email address
                        </label>

                        <form:input path="email"
                                    id="email"
                                    type="email"
                                    cssClass="login-input"
                                    placeholder="you@example.com"
                                    autocomplete="email"
                                    required="required"/>

                        <form:errors path="email"
                                     cssClass="field-error"/>

                    </div>


                    <!-- PASSWORD -->
                    <div class="login-field">

                        <label for="password">
                            Password
                        </label>

                        <form:password path="password"
                                       id="password"
                                       cssClass="login-input"
                                       placeholder="Enter your password"
                                       autocomplete="current-password"
                                       required="required"/>

                        <form:errors path="password"
                                     cssClass="field-error"/>

                    </div>
                    
                    <div class="login-options">

					    <label class="remember-me">
					        <input type="checkbox"
					               name="rememberMe"
					               value="true">
					
					        <span>Remember me</span>
					    </label>
					
					    <a href="${pageContext.request.contextPath}/forgot-password"
					       class="forgot-link">
					        Forgot password?
					    </a>
					
					</div>


                    <!-- SUBMIT -->
                    <button type="submit" class="login-submit">

                        Sign in
                        <span aria-hidden="true">→</span>

                    </button>

                </form:form>


                <!-- DIVIDER -->
                <div class="login-divider">
                    <span>NEW TO CLASSROOM?</span>
                </div>


                <!-- REGISTRATION -->
                <p class="signup-text">

                    Don't have an account?

                    <a class="signup-link"
                       href="${pageContext.request.contextPath}/register">
                        Create one →
                    </a>

                </p>


                <div class="form-bottom">
                    SECURE ACCESS · CLASSROOM
                </div>

            </div>

        </section>

    </section>

</main>

</body>
</html>