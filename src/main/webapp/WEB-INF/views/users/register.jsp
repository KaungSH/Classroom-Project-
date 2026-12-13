<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<link rel="icon" type="image/x-icon" href="${pageContext.request.contextPath}/favicon.ico?v=1" />

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Create Account | Аудитория</title>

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

        .register-page {
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 40px 24px;
        }

        .register-container {
            width: 100%;
            max-width: 1080px;
            min-height: 700px;
            display: grid;
            grid-template-columns: 0.9fr 1.1fr;
            background: #FFFFFF;
            border-radius: 22px;
            overflow: hidden;
            box-shadow: 0 20px 60px rgba(32, 40, 58, 0.09);
        }

        /* BRAND PANEL */

        .register-brand-panel {
            position: relative;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            padding: 46px;
            color: #FFFFFF;
            background: linear-gradient(
                145deg,
                #20283A 0%,
                #29364F 55%,
                #364667 100%
            );
            overflow: hidden;
        }

        .register-brand-panel::before {
            content: "";
            position: absolute;
            width: 330px;
            height: 330px;
            border: 1px solid rgba(255, 255, 255, 0.08);
            border-radius: 50%;
            right: -130px;
            top: 100px;
        }

        .register-brand-panel::after {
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
            max-width: 370px;
            margin: 0 0 20px;
            font-size: clamp(32px, 4vw, 43px);
            line-height: 1.2;
            font-weight: 700;
            letter-spacing: -1.8px;
        }

        .brand-content h1 span {
            color: #A6E3A1;
        }

        .brand-content p {
            max-width: 350px;
            margin: 0;
            color: #C1CAD8;
            font-size: 14px;
            line-height: 1.9;
        }

        .brand-features {
            display: flex;
            flex-direction: column;
            gap: 16px;
            margin-top: 38px;
        }

        .brand-feature {
            display: flex;
            align-items: center;
            gap: 12px;
            color: #DCE3ED;
            font-size: 13px;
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
            font-size: 14px;
        }

        .brand-footer {
            color: #9CAAC0;
            font-family: 'JetBrains Mono', monospace;
            font-size: 10px;
            letter-spacing: 0.5px;
        }

        /* REGISTER FORM PANEL */

        .register-form-panel {
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 48px 60px;
        }

        .register-form-content {
            width: 100%;
            max-width: 410px;
        }

        .form-heading {
            margin-bottom: 28px;
        }

        .form-heading .eyebrow {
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

        .register-field {
            margin-bottom: 17px;
        }

        .register-field label {
            display: block;
            margin-bottom: 8px;
            color: #364667;
            font-size: 12px;
            font-weight: 600;
        }

        .register-input {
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

        .register-input:focus {
            border-color: #7189B2;
            background: #FFFFFF;
            box-shadow: 0 0 0 3px rgba(113, 137, 178, 0.12);
        }

        .register-input::placeholder {
            color: #A3ADBA;
        }

        /* PROFILE IMAGE UPLOAD AND PREVIEW */

        .profile-upload {
            display: flex;
            align-items: center;
            gap: 13px;
            min-height: 80px;
            padding: 12px 14px;
            border: 1px dashed #C7D0DD;
            border-radius: 9px;
            background: #F9FAFC;
            transition: border-color 0.2s, background 0.2s;
        }

        .profile-upload:hover {
            border-color: #7189B2;
            background: #F5F7FA;
        }

        .upload-icon {
            width: 40px;
            height: 40px;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
            border-radius: 10px;
            background: #E9EEF5;
            color: #465B82;
            font-size: 18px;
        }

        /* Image preview */

        .profile-preview {
            display: none;
            width: 54px;
            height: 54px;
            flex-shrink: 0;
            border: 2px solid #A6E3A1;
            border-radius: 50%;
            object-fit: cover;
            background: #E9EEF5;
        }

        .upload-text {
            min-width: 0;
            flex: 1;
        }

        .upload-text strong {
            display: block;
            margin-bottom: 4px;
            color: #364667;
            font-size: 12px;
            font-weight: 600;
        }

        .upload-text span {
            display: block;
            color: #929EAE;
            font-size: 10px;
            overflow-wrap: anywhere;
        }

        .profile-upload input[type="file"] {
            width: 100%;
            max-width: 180px;
            color: #64748B;
            font-family: 'Inter', sans-serif;
            font-size: 10px;
        }

        .field-error {
            display: block;
            margin-top: 6px;
            color: #D9534F;
            font-size: 11px;
        }

        .register-error {
            margin-bottom: 19px;
            padding: 12px 14px;
            border: 1px solid #F1C5C5;
            border-radius: 8px;
            background: #FFF5F5;
            color: #B94444;
            font-size: 12px;
            line-height: 1.6;
        }

        .password-hint {
            margin-top: 7px;
            color: #929EAE;
            font-size: 10px;
            line-height: 1.6;
        }

        .register-submit {
            width: 100%;
            height: 47px;
            margin-top: 8px;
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

        .register-submit:hover {
            background: #29364F;
            box-shadow: 0 7px 18px rgba(41, 54, 79, 0.18);
            transform: translateY(-1px);
        }

        .register-submit:active {
            transform: translateY(0);
        }

        .form-divider {
            display: flex;
            align-items: center;
            gap: 14px;
            margin: 23px 0;
            color: #A3ADBA;
            font-family: 'JetBrains Mono', monospace;
            font-size: 9px;
            letter-spacing: 1px;
        }

        .form-divider::before,
        .form-divider::after {
            content: "";
            flex: 1;
            height: 1px;
            background: #E8ECF1;
        }

        .login-text {
            margin: 0;
            color: #7B8798;
            text-align: center;
            font-size: 12px;
        }

        .login-link {
            color: #364667;
            font-weight: 700;
            text-decoration: none;
        }

        .login-link:hover {
            color: #526B96;
            text-decoration: underline;
        }

        .form-bottom {
            margin-top: 26px;
            color: #A3ADBA;
            text-align: center;
            font-family: 'JetBrains Mono', monospace;
            font-size: 9px;
        }

        /* RESPONSIVE */

        @media (max-width: 850px) {
            .register-container {
                grid-template-columns: 0.8fr 1.2fr;
            }

            .register-brand-panel {
                padding: 35px;
            }

            .register-form-panel {
                padding: 40px 35px;
            }
        }

        @media (max-width: 650px) {
            .register-page {
                padding: 18px;
            }

            .register-container {
                max-width: 480px;
                grid-template-columns: 1fr;
            }

            .register-brand-panel {
                min-height: 210px;
                padding: 27px;
            }

            .brand-content {
                padding: 30px 0 10px;
            }

            .brand-content h1 {
                font-size: 29px;
            }

            .brand-content p,
            .brand-features,
            .brand-footer {
                display: none;
            }

            .register-form-panel {
                padding: 35px 27px;
            }
        }

        @media (max-width: 380px) {
            .register-form-panel {
                padding: 30px 20px;
            }

            .profile-upload {
                flex-wrap: wrap;
            }

            .profile-upload input[type="file"] {
                max-width: 100%;
            }
        }
    </style>
</head>

<body>

<div class="register-page">

    <div class="register-container">

        <!-- BRAND PANEL -->

        <aside class="register-brand-panel">

            <div class="brand-header">
                <div class="brand-logo">А</div>
                <span class="brand-name">Аудитория</span>
            </div>

            <div class="brand-content">

                <span class="brand-label">YOUR LEARNING SPACE</span>

                <h1>
                    A place to learn,
                    <span>grow,</span>
                    and connect.
                </h1>

                <p>
                    Create your account and become part of a
                    learning environment where knowledge is
                    shared and progress is made together.
                </p>

                <div class="brand-features">

                    <div class="brand-feature">
                        <span class="feature-icon">✓</span>
                        <span>Join classrooms and learning communities</span>
                    </div>

                    <div class="brand-feature">
                        <span class="feature-icon">✓</span>
                        <span>Keep track of assignments and progress</span>
                    </div>

                    <div class="brand-feature">
                        <span class="feature-icon">✓</span>
                        <span>Stay connected with your instructors</span>
                    </div>

                </div>

            </div>

            <div class="brand-footer">
                АУДИТОРИЯ // LEARNING MANAGEMENT SYSTEM
            </div>

        </aside>


        <!-- REGISTRATION FORM -->

        <main class="register-form-panel">

            <div class="register-form-content">

                <div class="form-heading">

                    <div class="eyebrow">GET STARTED</div>

                    <h2>Create your account</h2>

                    <p>
                        Enter your details below to get started
                        with your learning journey.
                    </p>

                </div>


                <!-- GENERAL ERROR MESSAGE -->

                <c:if test="${not empty error}">
                    <div class="register-error">
                        <c:out value="${error}"/>
                    </div>
                </c:if>


                <form:form
                    modelAttribute="user"
                    method="post"
                    action="${pageContext.request.contextPath}/register"
                    enctype="multipart/form-data">

                    <!-- USERNAME -->

                    <div class="register-field">

                        <label for="username">Username</label>

                        <form:input
                            path="username"
                            id="username"
                            cssClass="register-input"
                            placeholder="Enter your username"
                            autocomplete="username"
                            maxlength="50"
                            required="required"/>

                        <form:errors
                            path="username"
                            cssClass="field-error"/>

                    </div>


                    <!-- EMAIL -->

                    <div class="register-field">

                        <label for="email">Email address</label>

                        <form:input
                            path="email"
                            id="email"
                            type="email"
                            cssClass="register-input"
                            placeholder="you@example.com"
                            autocomplete="email"
                            maxlength="255"
                            required="required"/>

                        <form:errors
                            path="email"
                            cssClass="field-error"/>

                    </div>


                    <!-- PASSWORD -->

                    <div class="register-field">

                        <label for="password">Password</label>

                        <form:password
                            path="password"
                            id="password"
                            cssClass="register-input"
                            placeholder="Create a strong password"
                            autocomplete="new-password"
                            required="required"/>

                        <form:errors
                            path="password"
                            cssClass="field-error"/>

                        <div class="password-hint">
                            8–25 characters, including uppercase,
                            lowercase, a number, and a special character.
                        </div>

                    </div>


                    <!-- PROFILE IMAGE -->

                    <div class="register-field">

                        <label for="coverImgPart">
                            Profile picture
                            <span style="color: #929EAE; font-weight: 400;">
                                (Optional)
                            </span>
                        </label>

                        <div class="profile-upload">

                            <!-- Preview image -->
                            <img
                                id="profilePreview"
                                class="profile-preview"
                                src=""
                                alt="Profile picture preview"/>

                            <!-- Default upload icon -->
                            <div id="uploadIcon" class="upload-icon">
                                ↑
                            </div>

                            <div class="upload-text">
                                <strong id="uploadTitle">
                                    Choose a profile picture
                                </strong>

                                <span id="uploadDescription">
                                    Upload an image from your device
                                </span>
                            </div>

                            <input
                                type="file"
                                id="coverImgPart"
                                name="coverImgPart"
                                accept="image/*"/>

                        </div>

                    </div>


                    <!-- SUBMIT -->

                    <button type="submit" class="register-submit">
                        Create Account
                    </button>

                </form:form>


                <div class="form-divider">
                    ALREADY REGISTERED?
                </div>


                <p class="login-text">
                    Already have an account?
                    <a class="login-link"
                       href="${pageContext.request.contextPath}/login">
                        Sign in
                    </a>
                </p>


                <div class="form-bottom">
                    © АУДИТОРИЯ · YOUR LEARNING SPACE
                </div>

            </div>

        </main>

    </div>

</div>


<!-- PROFILE IMAGE PREVIEW SCRIPT -->

<script>
    const profileInput = document.getElementById("coverImgPart");
    const profilePreview = document.getElementById("profilePreview");
    const uploadIcon = document.getElementById("uploadIcon");
    const uploadTitle = document.getElementById("uploadTitle");
    const uploadDescription = document.getElementById("uploadDescription");

    let currentPreviewUrl = null;

    profileInput.addEventListener("change", function () {

        const file = this.files[0];

        // No file selected.
        if (!file) {
            profilePreview.style.display = "none";
            uploadIcon.style.display = "flex";

            uploadTitle.textContent = "Choose a profile picture";
            uploadDescription.textContent = "Upload an image from your device";

            if (currentPreviewUrl) {
                URL.revokeObjectURL(currentPreviewUrl);
                currentPreviewUrl = null;
            }

            return;
        }

        // Only accept image files.
        if (!file.type.startsWith("image/")) {
            alert("Please select a valid image file.");

            this.value = "";
            profilePreview.style.display = "none";
            uploadIcon.style.display = "flex";

            uploadTitle.textContent = "Choose a profile picture";
            uploadDescription.textContent = "Upload an image from your device";

            return;
        }

        // Release the previous preview URL.
        if (currentPreviewUrl) {
            URL.revokeObjectURL(currentPreviewUrl);
        }

        // Create a temporary URL for the selected image.
        currentPreviewUrl = URL.createObjectURL(file);

        // Display the image preview.
        profilePreview.src = currentPreviewUrl;
        profilePreview.style.display = "block";

        // Hide the default upload icon.
        uploadIcon.style.display = "none";

        // Update the upload text.
        uploadTitle.textContent = file.name;
        uploadDescription.textContent =
            "Selected · " + (file.size / 1024).toFixed(1) + " KB";

    });
</script>

</body>
</html>